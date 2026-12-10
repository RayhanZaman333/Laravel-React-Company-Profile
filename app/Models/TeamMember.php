<?php
namespace App\Models;
class TeamMember extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'team_members'; protected $guarded = ['id']; 
 protected function casts(): array { return ['socials' => 'array', 'is_featured' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
