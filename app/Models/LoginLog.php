<?php
namespace App\Models;
class LoginLog extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'login_logs'; protected $guarded = ['id']; 
 protected function casts(): array { return ['user_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; }
}
