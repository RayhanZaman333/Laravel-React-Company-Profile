<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('document_folders'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('document_folders'); }
};
