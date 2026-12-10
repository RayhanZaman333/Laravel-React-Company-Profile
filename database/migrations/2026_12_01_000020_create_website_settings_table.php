<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('website_settings'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('website_settings'); }
};
