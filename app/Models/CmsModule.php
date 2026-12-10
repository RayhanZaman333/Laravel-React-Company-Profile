<?php
namespace App\Models;
class CmsModule extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'modules'; protected $guarded = ['id']; 
 protected function casts(): array { return ['dynamic_module' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
