<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('page_sections'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('page_sections'); }
};
