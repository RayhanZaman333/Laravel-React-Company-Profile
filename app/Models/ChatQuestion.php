<?php
namespace App\Models;
class ChatQuestion extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'chat_questions'; protected $guarded = ['id']; 
 protected function casts(): array { return ['category_id' => 'integer', 'keywords' => 'array', 'order_no' => 'integer', 'status' => 'boolean']; }
}
