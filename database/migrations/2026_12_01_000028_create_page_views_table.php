<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('page_views'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('page_views'); }
};
