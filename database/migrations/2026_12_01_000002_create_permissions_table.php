<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('permissions'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('permissions'); }
};
