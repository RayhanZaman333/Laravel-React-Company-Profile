<?php
namespace App\Models;
class Sector extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'sectors'; protected $guarded = ['id']; 
 protected function casts(): array { return ['order_no' => 'integer', 'status' => 'boolean']; }
}
