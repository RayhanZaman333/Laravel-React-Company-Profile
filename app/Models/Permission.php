<?php
namespace App\Models;
class Permission extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'permissions'; protected $guarded = ['id']; 
 protected function casts(): array { return ['order_no' => 'integer', 'status' => 'boolean']; }
}
