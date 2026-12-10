<?php
namespace App\Models;
class ChatConversation extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'chat_conversations'; protected $guarded = ['id']; 
 protected function casts(): array { return ['order_no' => 'integer', 'status' => 'boolean']; }
}
