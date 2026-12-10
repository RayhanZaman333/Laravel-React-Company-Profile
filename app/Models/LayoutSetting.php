<?php
namespace App\Models;
class LayoutSetting extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'layout_settings'; protected $guarded = ['id']; 
 protected function casts(): array { return ['header' => 'array', 'footer' => 'array', 'menu' => 'array', 'order_no' => 'integer', 'status' => 'boolean']; }
}
