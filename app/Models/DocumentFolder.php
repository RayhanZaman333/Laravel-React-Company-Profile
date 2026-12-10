<?php
namespace App\Models;
class DocumentFolder extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'document_folders'; protected $guarded = ['id']; 
 protected function casts(): array { return ['order_no' => 'integer', 'status' => 'boolean']; }
}
