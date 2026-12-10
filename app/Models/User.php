<?php
namespace App\Models;
class User extends \Illuminate\Foundation\Auth\User {
 protected $table = 'users'; protected $guarded = ['id']; protected $hidden = ['password'];
 protected function casts(): array { return ['role_id' => 'integer', 'must_change_password' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
