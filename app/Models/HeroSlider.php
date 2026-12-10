<?php
namespace App\Models;
class HeroSlider extends \Illuminate\Database\Eloquent\Model {
 protected $table = 'hero_sliders'; protected $guarded = ['id']; 
 protected function casts(): array { return ['proof' => 'array', 'show_eyebrow' => 'boolean', 'show_description' => 'boolean', 'show_button' => 'boolean', 'show_secondary' => 'boolean', 'show_proof' => 'boolean', 'order_no' => 'integer', 'status' => 'boolean']; }
}
