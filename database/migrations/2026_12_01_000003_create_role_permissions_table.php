<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('role_permissions'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('role_permissions'); }
};
