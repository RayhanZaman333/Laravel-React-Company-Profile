<?php
namespace Database\Seeders;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use App\Support\Registry;
/** Non-destructive upgrade of the original CMS. Run after migrations. */
class CmsV2Seeder extends Seeder {
 public function run(): void {
  $seed=json_decode(file_get_contents(__DIR__.'/content.json'),true,512,JSON_THROW_ON_ERROR);
  DB::transaction(function()use($seed){
   $add=function($table,$row,$keys){unset($row['id']);$where=array_intersect_key($row,array_flip($keys));$existing=DB::table($table)->where($where)->first();if($existing)return $existing->id;foreach(Registry::get($table)['fields'] as $c=>$f)if($f['type']==='json'&&isset($row[$c]))$row[$c]=json_encode($row[$c],JSON_UNESCAPED_UNICODE);$row['created_at']=now();$row['updated_at']=now();return DB::table($table)->insertGetId($row);};
   $new=['news','news_images','project_capabilities','project_insights','project_clients','project_resources'];
   foreach($seed['modules'] as $row)if(in_array($row['module_key'],$new,true))$add('modules',$row,['module_key']);
   foreach($seed['permissions'] as $row){if(!in_array(explode('.',$row['slug'])[0],$new,true))continue;$pid=$add('permissions',$row,['slug']);foreach(['superadmin','admin','employee'] as $slug){$role=DB::table('roles')->where('slug',$slug)->value('id');if($role)$add('role_permissions',['role_id'=>$role,'permission_id'=>$pid,'order_no'=>(DB::table('role_permissions')->max('order_no')??0)+1,'status'=>1],['role_id','permission_id']);}}
   foreach($seed['news'] as $row){$nid=$add('news',$row,['slug']);foreach($seed['news_images'] as $image)if($image['news_id']===$row['id']){$image['news_id']=$nid;$add('news_images',$image,['news_id','title']);}}
   foreach($seed['projects'] as $p){$id=DB::table('projects')->where('slug',$p['slug'])->value('id');if(!$id)continue;foreach(['project_capabilities','project_insights','project_resources'] as $k)foreach($seed[$k] as $r)if($r['project_id']===$p['id']){$r['project_id']=$id;$add($k,$r,['project_id','title']);}foreach($seed['project_features'] as $f)if($f['project_id']===$p['id'])DB::table('project_features')->where('project_id',$id)->where('title',$f['title'])->where(fn($q)=>$q->whereNull('image')->orWhere('image',''))->update(['image'=>$f['image']]);}
   foreach(['news','news-detail'] as $type){$p=collect($seed['pages'])->firstWhere('template',$type);$page=DB::table('pages')->where('template',$type)->first();if(!$page){if(DB::table('pages')->where('slug',$p['slug'])->exists())$p['slug']='tse-'.$p['slug'];$id=$add('pages',$p,['slug']);}else $id=$page->id;foreach($seed['page_sections'] as $s)if($s['page_id']===$p['id']){$s['page_id']=$id;$add('page_sections',$s,['page_id','section_type']);}}
   $id=DB::table('pages')->where('template','project-detail')->value('id');if($id){$rows=collect($seed['page_sections'])->where('page_id',11);foreach($rows as $s){$s['page_id']=$id;$sectionId=$add('page_sections',$s,['page_id','section_type']);$current=DB::table('page_sections')->find($sectionId);if($current->content_type==='template')DB::table('page_sections')->where('id',$sectionId)->update(['title'=>$s['title'],'order_no'=>$s['order_no']]);}}
   foreach(DB::table('layout_settings')->get() as $layout){$footer=json_decode($layout->footer??'{}',true)?:[];$columns=$footer['columns']??[];$found=false;foreach($columns as $col)foreach($col['links']??[] as $link)if(($link[1]??'')==='news')$found=true;if(!$found){if(!$columns)$columns[]=['title'=>'Quick Links','links'=>[]];$target=0;foreach($columns as $i=>$col)if(strtolower($col['title']??'')==='quick links'){$target=$i;break;}$columns[$target]['links'][]=['News & Insights','news'];$footer['columns']=$columns;DB::table('layout_settings')->where('id',$layout->id)->update(['footer'=>json_encode($footer,JSON_UNESCAPED_UNICODE)]);}}
   DB::table('website_settings')->where(fn($q)=>$q->whereNull('whatsapp_message')->orWhere('whatsapp_message',''))->update(['whatsapp_message'=>'Hello TSE, I would like to discuss a software solution for my business.']);
   DB::table('website_settings')->where(fn($q)=>$q->whereNull('notification_email')->orWhereIn('notification_email',['','infos@tsebd.com']))->update(['notification_email'=>'info@tsebd.com']);
  });
 }
}
