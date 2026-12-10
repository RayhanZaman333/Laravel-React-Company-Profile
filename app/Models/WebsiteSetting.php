<?php
namespace App\Models;
class WebsiteSetting extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'website_settings'; protected $guarded = ['id']; 
 protected function casts(): array { return ['phones' => 'array', 'emails' => 'array', 'socials' => 'array', 'order_no' => 'integer', 'status' => 'boolean']; }
}
