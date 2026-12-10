<?php
namespace App\Models;
class ProjectClient extends \Illuminate\Database\Eloquent\Model { protected $table = 'project_clients'; protected $guarded = ['id']; protected function casts(): array { return ['project_id' => 'integer', 'client_id' => 'integer', 'order_no' => 'integer', 'status' => 'boolean']; } }
