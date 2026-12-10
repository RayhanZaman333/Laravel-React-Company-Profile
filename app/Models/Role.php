<?php
namespace App\Models;
class Role extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'roles'; protected $guarded = ['id']; 
 protected function casts(): array { return ['order_no' => 'integer', 'status' => 'boolean']; }
}
