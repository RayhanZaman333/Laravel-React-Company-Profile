<?php
namespace App\Models;
class ProjectFeature extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'project_features'; protected $guarded = ['id']; 
 protected function casts(): array { return ['project_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; }
}
