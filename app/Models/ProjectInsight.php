<?php
namespace App\Models;
class ProjectInsight extends \Illuminate\Database\Eloquent\Model { protected $table = 'project_insights'; protected $guarded = ['id']; protected function casts(): array { return ['project_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; } }
