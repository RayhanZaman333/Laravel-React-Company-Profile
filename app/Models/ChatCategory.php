<?php
namespace App\Models;
class ChatCategory extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'chat_categories'; protected $guarded = ['id']; 
 protected function casts(): array { return ['order_no' => 'integer', 'status' => 'boolean']; }
}
