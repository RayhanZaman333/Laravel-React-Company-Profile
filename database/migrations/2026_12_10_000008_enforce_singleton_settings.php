<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\{DB,Schema};
return new class extends Migration {
 public function up():void {
  $tables=['website_settings','layout_settings'];
  foreach($tables as $table)if(DB::table($table)->count()>1)throw new \RuntimeException("Multiple $table records exist. Back up and reconcile them before migrating; no records were deleted.");
  foreach($tables as $table){
   if(!Schema::hasColumn($table,'singleton_key'))Schema::table($table,fn(Blueprint $t)=>$t->unsignedTinyInteger('singleton_key')->default(1)->unique());
   DB::table($table)->update(['order_no'=>1,'status'=>1]);
  }
 }
 public function down():void {
  foreach(['website_settings','layout_settings'] as $table)if(Schema::hasColumn($table,'singleton_key'))Schema::table($table,function(Blueprint $t){$t->dropUnique(['singleton_key']);$t->dropColumn('singleton_key');});
 }
};
