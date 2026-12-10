<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration {
 public function up(): void { \App\Support\SchemaFactory::create('chat_conversations'); }
 public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('chat_conversations'); }
};
