<?php

namespace Tests\Feature;

use Tests\TestCase;

class InfoCardComponentTest extends TestCase {
  public function test_it_renders_close_button_paired_inputs_and_actions(): void {
    $html = $this->blade(<<<'BLADE'
      <x-company::info-card
        state="info-test"
        data-follow="info-card"
        action="/approve"
        title="Jane Doe"
        :fields="[
          ['label' => 'First', 'name' => 'fname', 'class' => 'fname', 'value' => 'Jane'],
          ['label' => 'Last', 'name' => 'lname', 'class' => 'lname', 'value' => 'Doe'],
          ['label' => 'Amount', 'name' => 'amount', 'value' => '500'],
        ]"
        :hidden="['code_request_payment' => 'RP1']"
      />
      BLADE);

    $html->assertSee('class="row"', false);
    $html->assertSee('class="main-input"', false);
    $html->assertSee('name="fname"', false);
    $html->assertSee('name="lname"', false);
    $html->assertSee('name="code_request_payment" value="RP1"', false);
    $html->assertSee('close-profile', false);
    $html->assertSee('name="action" value="reject"', false);
    $html->assertSee('name="action" value="acceptance"', false);
    $html->assertSee('Jane Doe', false);
  }

  public function test_it_wraps_every_two_main_inputs_in_a_row(): void {
    $html = $this->blade(<<<'BLADE'
      <x-company::info-card
        action="/save"
        :fields="[
          ['label' => 'A', 'name' => 'a'],
          ['label' => 'B', 'name' => 'b'],
          ['label' => 'C', 'name' => 'c'],
          ['label' => 'D', 'name' => 'd'],
        ]"
      />
      BLADE);

    $rendered = (string) $html;
    $this->assertSame(4, substr_count($rendered, 'class="main-input"'));
    $this->assertSame(2, substr_count($rendered, 'class="row"'));
  }

  public function test_it_can_hide_actions_and_override_defaults(): void {
    $html = $this->blade(<<<'BLADE'
      <x-company::info-card
        :show-image="false"
        :show-accept="false"
        :show-reject="false"
        :accept="['label' => 'Approve', 'value' => 'approved']"
      />
      BLADE);

    $html->assertDontSee('full-name-card', false);
    $html->assertDontSee('value="acceptance"', false);
    $html->assertDontSee('value="reject"', false);
  }
}
