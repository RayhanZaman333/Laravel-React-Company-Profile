<?php
namespace App\Models;
class Page extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'pages'; protected $guarded = ['id']; 
 protected function casts(): array { return ['show_breadcrumb' => 'boolean', 'show_title' => 'boolean', 'show_summary' => 'boolean', 'show_button' => 'boolean', 'noindex' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
