<?php
namespace App\Models;
class CompanyCertificate extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'certificates'; protected $guarded = ['id']; 
 protected function casts(): array { return ['is_featured' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
