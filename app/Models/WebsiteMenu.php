<?php
namespace App\Models;
class WebsiteMenu extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'website_menus'; protected $guarded = ['id']; 
 protected function casts(): array { return ['parent_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; }
}
