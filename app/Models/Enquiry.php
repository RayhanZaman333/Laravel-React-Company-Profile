<?php
namespace App\Models;
class Enquiry extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'enquiries'; protected $guarded = ['id']; 
 protected function casts(): array { return ['order_no' => 'integer', 'status' => 'boolean']; }
}
