<?php
namespace App\Models;
class Project extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'projects'; protected $guarded = ['id']; 
 protected function casts(): array { return ['outcomes' => 'array', 'stories' => 'array', 'technologies' => 'array', 'process' => 'array', 'illustrative' => 'boolean', 'client_id' => 'integer', 'is_featured' => 'boolean', 'service_ids' => 'array', 'order_no' => 'integer', 'status' => 'boolean']; }
}
