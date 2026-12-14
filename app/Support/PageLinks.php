<?php
namespace App\Support;
use Illuminate\Support\Facades\DB;
class PageLinks {
 static function rename(string $module,string $old,string $new,?string $template=null):void {
  // Built-in template identifiers remain stable, custom and edited slugs are rewritten.
  $prefixes=$module==='pages'?['']:[$module.'/'];
  if($module!=='pages'){$base=DB::table('pages')->where('template',$module)->value('slug');if($base)$prefixes[]=$base.'/';}
  $rewrite=function($value)use($prefixes,$old,$new,$module){if(!is_string($value))return $value;foreach(array_unique($prefixes) as $prefix){$from=$prefix.$old;$to=$prefix.$new;if($value===$from)return $to;if($module==='pages'&&str_starts_with($value,$from.'/'))return $to.substr($value,strlen($from));}return $value;};
  foreach(['website_menus'=>['link_page'],'hero_sliders'=>['link_page','secondary_page'],'pages'=>['link_page','secondary_page']] as $table=>$fields){foreach(DB::table($table)->get() as $row){$updates=[];foreach($fields as $field)if(isset($row->$field)&&($next=$rewrite($row->$field))!==$row->$field)$updates[$field]=$next;if($updates)DB::table($table)->where('id',$row->id)->update($updates);}}
  foreach(DB::table('layout_settings')->get() as $row){$footer=json_decode($row->footer??'{}',true)?:[];$original=$footer;foreach($footer['columns']??[] as $i=>$column)foreach($column['links']??[] as $j=>$link)if(isset($link[1]))$footer['columns'][$i]['links'][$j][1]=$rewrite($link[1]);foreach($footer['legal']??[] as $i=>$link)if(isset($link[1]))$footer['legal'][$i][1]=$rewrite($link[1]);if($footer!==$original)DB::table('layout_settings')->where('id',$row->id)->update(['footer'=>json_encode($footer,JSON_UNESCAPED_UNICODE)]);}
 }
}
