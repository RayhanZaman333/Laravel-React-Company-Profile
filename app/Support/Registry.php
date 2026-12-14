<?php
namespace App\Support;
use Illuminate\Support\Facades\DB;
class Registry {
 static function all():array{return json_decode(file_get_contents(resource_path('cms/modules.json')),true,512,JSON_THROW_ON_ERROR);}
 static function get(string $key):array{return self::all()[$key]??abort(404);}
 static function model(string $key):string{return 'App\\Models\\'.self::get($key)['model'];}
 static function can($u,string $permission):bool{
  if(!$u||!$u->status)return false;
  $role=DB::table('roles')->where('id',$u->role_id)->where('status',1)->first(); if(!$role)return false;
  if($role->slug==='superadmin')return true;
  return DB::table('role_permissions as rp')->join('permissions as p','p.id','=','rp.permission_id')->where('rp.role_id',$role->id)->where('rp.status',1)->where('p.status',1)->where('p.slug',$permission)->exists();
 }
 static function authorize(string $p):void{abort_unless(self::can(auth()->user(),$p),403);}
 static function super():bool{return auth()->check()&&DB::table('roles')->where('id',auth()->user()->role_id)->where('slug','superadmin')->exists();}
 static function publicFields(string $k):array{return array_keys(self::get($k)['fields']);}
 static function active(string $k){$q=(self::model($k))::query();return !empty(self::get($k)['singleton'])?$q->orderBy('id'):$q->where('status',1)->orderBy('order_no')->orderBy('id');}
}
