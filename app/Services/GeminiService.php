<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

/**
 * Gemini vision extraction for InBody report images.
 *
 * The API key lives in the server environment (GEMINI_API_KEY) and is never
 * exposed to the browser: the client uploads the image to our endpoint and
 * receives only the extracted JSON values.
 */
class GeminiService {
  /**
   * Extract the InBody metrics printed on the sheet.
   *
   * @return array<string, int|float|null>
   */
  public function extractInbody(string $imagePath, string $mimeType): array {
    $key = (string) config('services.gemini.key');
    if ($key === '') {
      throw new \RuntimeException(__('messages.gemini-key-missing'));
    }
    $model = (string) config('services.gemini.model', 'gemini-2.5-flash');
    $imageData = base64_encode((string) file_get_contents($imagePath));
    if ($imageData === '') {
      throw new \RuntimeException(__('messages.gemini-invalid-response'));
    }

    $payload = [
      'contents' => [[
        'parts' => [
          ['text' => $this->prompt()],
          ['inlineData' => ['mimeType' => $mimeType, 'data' => $imageData]],
        ],
      ]],
      'generationConfig' => [
        'responseMimeType' => 'application/json',
        'responseSchema' => $this->schema(),
        'temperature' => 0,
      ],
    ];

    $response = null;
    $attempts = 3;
    for ($attempt = 1; $attempt <= $attempts; $attempt++) {
      $response = Http::timeout(90)
        ->withHeaders(['Content-Type' => 'application/json'])
        ->post("https://generativelanguage.googleapis.com/v1beta/models/{$model}:generateContent?key={$key}", $payload);
      // Retry transient overload / rate-limit responses.
      if (!in_array($response->status(), [429, 500, 502, 503, 504], true) || $attempt === $attempts) {
        break;
      }
      sleep($attempt * 2);
    }

    if ($response->failed()) {
      Log::error('Gemini inbody extraction failed', [
        'status' => $response->status(),
        'body' => $response->json(),
      ]);
      throw new \RuntimeException(__('messages.gemini-request-failed'));
    }

    $text = $response->json('candidates.0.content.parts.0.text');
    $data = json_decode((string) $text, true);
    if (!is_array($data)) {
      Log::error('Gemini inbody extraction returned invalid JSON', ['text' => $text]);
      throw new \RuntimeException(__('messages.gemini-invalid-response'));
    }

    // Keep only the expected numeric (or null) fields.
    $clean = [];
    foreach (array_keys($this->schema()['properties']) as $field) {
      $value = $data[$field] ?? null;
      $clean[$field] = is_numeric($value) ? $value + 0 : null;
    }
    return $clean;
  }

  protected function prompt(): string {
    return <<<PROMPT
You are an OCR engine for InBody body-composition report sheets (the printed report a gym client photographs).
Read the image and extract ONLY values that are actually printed on the sheet.
Guidelines:
- Summary section: Weight (kg), Skeletal Muscle Mass / SMM (kg), Percent Body Fat / PBF (%), BMI, Basal Metabolic Rate in kcal (may be labelled BMR or Kcal), Total Body Water / TBW (L), Protein (kg), Body Fat Mass (kg).
- Segmental section: Lean mass and Fat mass (kg) printed next to each arm and each leg in the body diagram.
- Keep the printed precision exactly (e.g. 35.1, 28.5, 20.8).
- If a value is not visible or unreadable, return null for that field.
- Never guess, compute or interpolate values that are not printed.
Return JSON matching the provided schema.
PROMPT;
  }

  protected function schema(): array {
    $properties = [];
    foreach ([
      'weight_kg', 'bmi', 'pbf_percent', 'smm_kg', 'kcal', 'water_l', 'fat_mass_kg', 'protein_kg',
      'left_arm_lean_kg', 'right_arm_lean_kg', 'left_leg_lean_kg', 'right_leg_lean_kg',
      'left_arm_fat_kg', 'right_arm_fat_kg', 'left_leg_fat_kg', 'right_leg_fat_kg',
    ] as $field) {
      $properties[$field] = ['type' => 'NUMBER', 'nullable' => true];
    }
    return [
      'type' => 'OBJECT',
      'properties' => $properties,
      'required' => array_keys($properties),
    ];
  }
}
