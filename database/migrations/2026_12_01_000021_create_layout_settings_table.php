<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('layout_settings'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('layout_settings'); }
};
