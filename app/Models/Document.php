<?php
namespace App\Models;
class Document extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'documents'; protected $guarded = ['id']; 
 protected function casts(): array { return ['folder_id' => 'integer', 'is_featured' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
