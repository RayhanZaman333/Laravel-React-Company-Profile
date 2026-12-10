<?php
namespace App\Models;
class Client extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'clients'; protected $guarded = ['id']; 
 protected function casts(): array { return ['is_featured' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
