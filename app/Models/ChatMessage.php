<?php
namespace App\Models;
class ChatMessage extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'chat_messages'; protected $guarded = ['id']; 
 protected function casts(): array { return ['conversation_id' => 'integer', 'user_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; }
}
