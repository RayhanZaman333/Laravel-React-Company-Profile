<?php
namespace App\Models;
class NewsImage extends \Illuminate\Database\Eloquent\Model { protected $table = 'news_images'; protected $guarded = ['id']; protected function casts(): array { return ['news_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; } }
