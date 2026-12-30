<?php

namespace App\Services;

use App\Models\ArticleTranslation;
use DOMDocument;
use DOMElement;
use DOMNode;

class ArticleContent {
  public const MAX_DEPTH = 8;

  public const HEADING_MAX = 255;

  public static function decode(?string $raw): ?array {
    $raw = trim((string) $raw);
    if ($raw === '' || $raw[0] !== '[') {
      return null;
    }

    $decoded = json_decode($raw, true);
    if (!is_array($decoded) || !array_is_list($decoded)) {
      return null;
    }

    return self::normalize($decoded);
  }

  public static function normalize(array $nodes, int $depth = 0): array {
    $result = [];

    foreach ($nodes as $node) {
      if (!is_array($node)) {
        continue;
      }

      $heading = mb_substr(self::cleanLine($node['heading'] ?? ''), 0, self::HEADING_MAX);
      $description = self::cleanDescription($node['description'] ?? '');
      $children = [];

      if ($depth < self::MAX_DEPTH && is_array($node['children'] ?? null)) {
        $children = self::normalize($node['children'], $depth + 1);
      }

      if ($heading === '' && $description === '' && $children === []) {
        continue;
      }

      $result[] = [
        'heading' => $heading,
        'description' => $description,
        'children' => $children,
      ];
    }

    return $result;
  }

  public static function render(array $nodes): string {
    $nodes = self::normalize($nodes);
    if ($nodes === []) {
      return '';
    }

    return self::renderList($nodes, 0);
  }

  public static function parseHtml(?string $html): array {
    $html = trim((string) $html);
    if ($html === '') {
      return [];
    }

    $previous = libxml_use_internal_errors(true);
    $dom = new DOMDocument('1.0', 'UTF-8');
    $wrapped = '<!DOCTYPE html><html><head><meta http-equiv="Content-Type" content="text/html; charset=utf-8"></head>'
      . '<body><div id="__article_root">' . $html . '</div></body></html>';
    $dom->loadHTML($wrapped, LIBXML_NONET);
    libxml_clear_errors();
    libxml_use_internal_errors($previous);

    $root = null;
    foreach ($dom->getElementsByTagName('div') as $div) {
      if ($div->getAttribute('id') === '__article_root') {
        $root = $div;
        break;
      }
    }
    if (!$root) {
      return [];
    }

    return self::nodesFromContainer($root);
  }

  public static function fromTranslation(?ArticleTranslation $translation): array {
    if (!$translation) {
      return [];
    }

    $structure = $translation->structure;
    if (is_string($structure)) {
      $decoded = json_decode($structure, true);
      $structure = is_array($decoded) ? $decoded : null;
    }

    if (is_array($structure) && $structure !== []) {
      return self::normalize($structure);
    }

    return self::parseHtml($translation->content);
  }

  public static function fromSubmitted(?string $raw): array {
    $tree = self::decode($raw);
    if ($tree !== null) {
      return $tree;
    }

    return self::parseHtml($raw);
  }

  public static function hasContent(?string $raw): bool {
    $raw = trim((string) $raw);
    if ($raw === '') {
      return false;
    }

    $tree = self::decode($raw);

    return $tree === null ? true : $tree !== [];
  }

  public static function forSave(?string $raw): array {
    $raw = trim((string) $raw);
    $tree = self::decode($raw);

    if ($tree !== null) {
      return [
        'content' => $tree === [] ? '' : self::render($tree),
        'structure' => $tree === [] ? null : $tree,
      ];
    }

    return [
      'content' => $raw,
      'structure' => $raw === '' ? null : (self::parseHtml($raw) ?: null),
    ];
  }

  public static function toJson(array $nodes): string {
    $json = json_encode(self::normalize($nodes), JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);

    return $json === false ? '[]' : $json;
  }

  private static function cleanLine(mixed $value): string {
    if (!is_string($value) && !is_numeric($value)) {
      return '';
    }

    return trim(preg_replace('/\s+/u', ' ', (string) $value) ?? '');
  }

  private static function cleanDescription(mixed $value): string {
    if (!is_string($value) && !is_numeric($value)) {
      return '';
    }

    $lines = preg_split('/\r\n|\r|\n/', (string) $value) ?: [];
    $lines = array_map(static fn ($line) => trim($line), $lines);
    $lines = array_filter($lines, static fn ($line) => $line !== '');

    return implode("\n", $lines);
  }

  private static function renderList(array $nodes, int $depth): string {
    $html = "<ol>\n";
    foreach ($nodes as $node) {
      $html .= "<li>\n";
      if ($node['heading'] !== '') {
        $tag = 'h' . min(2 + $depth, 6);
        $html .= '<' . $tag . '>' . self::renderInline($node['heading']) . '</' . $tag . ">\n";
      }
      foreach (explode("\n", $node['description']) as $line) {
        if ($line === '') {
          continue;
        }
        $html .= '<p>' . self::renderInline($line) . "</p>\n";
      }
      if ($node['children'] !== []) {
        $html .= self::renderList($node['children'], $depth + 1);
      }
      $html .= "</li>\n";
    }
    $html .= '</ol>';

    return $html;
  }

  private static function renderInline(string $text): string {
    $escaped = htmlspecialchars($text, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    $formatted = preg_replace('/\*\*(.+?)\*\*/us', '<strong>$1</strong>', $escaped);

    return $formatted ?? $escaped;
  }

  private static function nodesFromContainer(DOMElement $container): array {
    $nodes = [];
    $loose = [];

    foreach ($container->childNodes as $child) {
      if ($child instanceof DOMElement && in_array(strtolower($child->nodeName), ['ol', 'ul'], true)) {
        foreach (self::nodesFromList($child) as $node) {
          $nodes[] = $node;
        }
        continue;
      }
      if ($child instanceof DOMElement || $child->nodeType === XML_TEXT_NODE) {
        $loose[] = $child;
      }
    }

    if ($loose !== []) {
      $nodes = array_merge(self::nodesFromMixed($loose), $nodes);
    }

    return self::normalize($nodes);
  }

  private static function nodesFromMixed(iterable $children): array {
    $nodes = [];

    foreach ($children as $child) {
      if ($child instanceof DOMElement) {
        $tag = strtolower($child->nodeName);
        if (preg_match('/^h[1-6]$/', $tag)) {
          $nodes[] = ['heading' => self::plainText($child), 'description' => '', 'children' => []];
          continue;
        }
        if (in_array($tag, ['ol', 'ul'], true)) {
          foreach (self::nodesFromList($child) as $nested) {
            if ($nodes !== []) {
              $nodes[count($nodes) - 1]['children'][] = $nested;
            } else {
              $nodes[] = $nested;
            }
          }
          continue;
        }
        $line = self::blockText($child);
        if ($line !== '') {
          self::appendDescription($nodes, $line);
        }
      } elseif ($child->nodeType === XML_TEXT_NODE) {
        $line = self::plainTextValue($child->textContent);
        if ($line !== '') {
          self::appendDescription($nodes, $line);
        }
      }
    }

    return $nodes;
  }

  private static function appendDescription(array &$nodes, string $line): void {
    if ($nodes === []) {
      $nodes[] = ['heading' => '', 'description' => '', 'children' => []];
    }
    $index = count($nodes) - 1;
    $nodes[$index]['description'] .= ($nodes[$index]['description'] === '' ? '' : "\n") . $line;
  }

  private static function nodesFromList(DOMElement $list): array {
    $nodes = [];

    foreach ($list->childNodes as $li) {
      if (!$li instanceof DOMElement || strtolower($li->nodeName) !== 'li') {
        continue;
      }

      $heading = '';
      $lines = [];
      $children = [];

      foreach ($li->childNodes as $child) {
        if ($child instanceof DOMElement) {
          $tag = strtolower($child->nodeName);

          if (preg_match('/^h[1-6]$/', $tag)) {
            $text = self::plainText($child);
            if ($text === '') {
              continue;
            }
            if ($heading === '' && $lines === [] && $children === []) {
              $heading = $text;
            } else {
              $lines[] = $text;
            }
            continue;
          }

          if (in_array($tag, ['ol', 'ul'], true)) {
            foreach (self::nodesFromList($child) as $nested) {
              $children[] = $nested;
            }
            continue;
          }

          $line = self::blockText($child);
          if ($line !== '') {
            $lines[] = $line;
          }
        } elseif ($child->nodeType === XML_TEXT_NODE) {
          $line = self::plainTextValue($child->textContent);
          if ($line !== '') {
            $lines[] = $line;
          }
        }
      }

      if ($heading === '' && $lines === [] && $children !== []) {
        foreach ($children as $nested) {
          $nodes[] = $nested;
        }
        continue;
      }

      $nodes[] = [
        'heading' => $heading,
        'description' => implode("\n", $lines),
        'children' => $children,
      ];
    }

    return $nodes;
  }

  private static function plainText(DOMElement $element): string {
    return self::plainTextValue($element->textContent);
  }

  private static function plainTextValue(?string $value): string {
    return trim(preg_replace('/\s+/u', ' ', (string) $value) ?? '');
  }

  private static function blockText(DOMElement $element): string {
    $text = self::inlineText($element);

    return trim(preg_replace('/\s+/u', ' ', $text) ?? '');
  }

  private static function inlineText(DOMNode $node): string {
    $out = '';

    foreach ($node->childNodes as $child) {
      if ($child->nodeType === XML_TEXT_NODE || $child->nodeType === XML_CDATA_SECTION_NODE) {
        $out .= $child->textContent;
        continue;
      }

      if (!$child instanceof DOMElement) {
        continue;
      }

      $tag = strtolower($child->nodeName);
      if ($tag === 'br') {
        $out .= ' ';
        continue;
      }

      $inner = self::inlineText($child);

      if (in_array($tag, ['strong', 'b'], true) && trim($inner) !== '') {
        if (preg_match('/^(\s*)(.*?)(\s*)$/su', $inner, $matches)) {
          $inner = $matches[1] . '**' . $matches[2] . '**' . $matches[3];
        } else {
          $inner = '**' . $inner . '**';
        }
      }

      $out .= $inner;
    }

    return $out;
  }
}
