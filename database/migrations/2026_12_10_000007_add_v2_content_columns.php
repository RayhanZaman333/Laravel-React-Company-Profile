<?php
use Illuminate\Database\Migrations\Migration;use Illuminate\Support\Facades\Schema;use Illuminate\Database\Schema\Blueprint;
return new class extends Migration { public function up(): void {
if(!Schema::hasColumn('projects','demo_video_file')) Schema::table('projects',fn(Blueprint $t)=>$t->string('demo_video_file')->nullable());
if(!Schema::hasColumn('projects','demo_video_title')) Schema::table('projects',fn(Blueprint $t)=>$t->string('demo_video_title')->nullable());
if(!Schema::hasColumn('projects','demo_video_url')) Schema::table('projects',fn(Blueprint $t)=>$t->string('demo_video_url')->nullable());
if(!Schema::hasColumn('project_features','image')) Schema::table('project_features',fn(Blueprint $t)=>$t->string('image')->nullable());
if(!Schema::hasColumn('website_settings','whatsapp_number')) Schema::table('website_settings',fn(Blueprint $t)=>$t->string('whatsapp_number')->nullable());
if(!Schema::hasColumn('website_settings','whatsapp_message')) Schema::table('website_settings',fn(Blueprint $t)=>$t->text('whatsapp_message')->nullable());
} public function down(): void { /* Non-destructive: columns may have been created by the original registry-based migrations. */ } };
