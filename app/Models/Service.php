<?php
namespace App\Models;
class Service extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'services'; protected $guarded = ['id']; 
 protected function casts(): array { return ['focus' => 'array', 'usecases' => 'array', 'process' => 'array', 'is_featured' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
