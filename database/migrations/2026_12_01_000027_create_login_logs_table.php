<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('login_logs'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('login_logs'); }
};
