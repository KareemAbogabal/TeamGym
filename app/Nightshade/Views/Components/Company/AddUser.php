<?php

namespace Nightshade\Views\Components\Company;

use Illuminate\View\Component;

class AddUser extends Component {
  public function __construct(
    public string $state = 'add',
    public string $dataFollow = 'add-user',
  ) {}
  public function render() {
    return view('components.company.addUser');
  }
}