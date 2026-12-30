<?php

namespace Nightshade\Views\Components\Company;
use Illuminate\View\Component;

class InfoCard extends Component {
  public function __construct(
    public string $state = 'info',
    public string $dataFollow = '',
    public string $action = '',
    public string $method = 'post',
    public string $formClass = '',
    public string $title = '',
    public string $subtitle = 'client',
    public string $img = '',
    public string $imgClass = 'img-card',
    public bool $showImage = true,
    public array $fields = [],
    public array $hidden = [],
    public array $accept = [],
    public array $reject = [],
    public bool $showAccept = true,
    public bool $showReject = true,
    public bool $verified = false,
    public string $closeLabel = '',
  ) {}

  public function acceptButton(): array {
    return array_merge([
      'name' => 'action',
      'value' => 'acceptance',
      'label' => __('messages.approve'),
      'class' => 'acceptance view-profile tg-btn tg-btn--success',
    ], $this->accept);
  }

  public function rejectButton(): array {
    return array_merge([
      'name' => 'action',
      'value' => 'reject',
      'label' => __('messages.reject'),
      'class' => 'reject tg-btn tg-btn--danger',
    ], $this->reject);
  }

  public function render() {
    return view('components.company.info-card');
  }
}
