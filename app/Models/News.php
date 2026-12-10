<?php
namespace App\Models;
class News extends \Illuminate\Database\Eloquent\Model { protected $table = 'news'; protected $guarded = ['id']; protected function casts(): array { return ['tags' => 'array', 'is_featured' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; } }
