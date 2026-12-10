<?php
namespace App\Models;
class ProjectCapability extends \Illuminate\Database\Eloquent\Model { protected $table = 'project_capabilities'; protected $guarded = ['id']; protected function casts(): array { return ['project_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; } }
