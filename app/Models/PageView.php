<?php
namespace App\Models;
class PageView extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'page_views'; protected $guarded = ['id']; 
 protected function casts(): array { return ['views' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; }
}
