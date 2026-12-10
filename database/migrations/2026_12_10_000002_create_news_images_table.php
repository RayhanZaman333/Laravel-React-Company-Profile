<?php
use Illuminate\Database\Migrations\Migration;
return new class extends Migration { public function up(): void { \App\Support\SchemaFactory::create('news_images'); } public function down(): void { \Illuminate\Support\Facades\Schema::dropIfExists('news_images'); } };
