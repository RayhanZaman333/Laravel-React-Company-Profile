<?php
namespace App\Models;
class RolePermission extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'role_permissions'; protected $guarded = ['id']; 
 protected function casts(): array { return ['role_id' => 'integer', 'permission_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; }
}
