<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('modules'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('modules'); }
};
