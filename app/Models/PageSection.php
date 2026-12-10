<?php
namespace App\Models;
class PageSection extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'page_sections'; protected $guarded = ['id']; 
 protected function casts(): array { return ['page_id' => 'integer', 'dynamic_module_id' => 'integer', 'conditions' => 'array', 'sorts' => 'array', 'limit_count' => 'integer', 'mapping' => 'array', 'styles' => 'array', 'elements' => 'array', 'bindings' => 'array', 'show_heading' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
