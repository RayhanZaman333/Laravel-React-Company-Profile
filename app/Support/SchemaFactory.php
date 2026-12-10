<?php
namespace App\Support;
use Illuminate\Support\Facades\Schema; use Illuminate\Database\Schema\Blueprint;
class SchemaFactory { static function create(string $key):void{Schema::create($key,function(Blueprint $t)use($key){$t->id();foreach(Registry::get($key)['fields'] as $name=>$field){$c=match($field['type']){'string'=>$t->string($name),'text'=>$t->text($name),'longtext'=>$t->longText($name),'json'=>$t->json($name),'bool'=>$t->boolean($name),'integer'=>$t->bigInteger($name)};$c->nullable();if(!empty($field['unique']))$c->unique();}$t->timestamps();$t->index('order_no');$t->index('status');if($key==='role_permissions')$t->unique(['role_id','permission_id']);if($key==='page_views')$t->unique(['path','day']);});}}
