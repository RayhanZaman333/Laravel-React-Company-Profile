<?php
namespace App\Models;
class ProjectImage extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'project_images'; protected $guarded = ['id']; 
 protected function casts(): array { return ['project_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; }
}
