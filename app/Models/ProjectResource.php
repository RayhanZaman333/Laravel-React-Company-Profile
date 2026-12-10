<?php
namespace App\Models;
class ProjectResource extends \Illuminate\Database\Eloquent\Model { protected $table = 'project_resources'; protected $guarded = ['id']; protected function casts(): array { return ['project_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; } }
