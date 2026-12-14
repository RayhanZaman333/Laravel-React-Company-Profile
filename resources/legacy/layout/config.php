<?php
function tse_base():string{return rtrim(request()->getBaseUrl(),'/');}
function tse_path(string $path=''):string{return url(ltrim($path,'/'));}
function tse_page(string $path=''):string {global $CMS_PAGES;$path=trim($path,'/');if($path==='home'||$path===($CMS_PAGES['home']['slug']??'home'))$path='';if(isset($CMS_PAGES[$path]))$path=$CMS_PAGES[$path]['slug'];elseif(preg_match('~^(services|projects|news)/(.+)$~',$path,$m)&&isset($CMS_PAGES[$m[1]]))$path=$CMS_PAGES[$m[1]]['slug'].'/'.$m[2];return tse_path($path);}
function tse_asset(string $path):string{
 $path=preg_replace('~^images/(?:hero/|services/)?(/storage/)~','$1',$path);
 if(str_starts_with($path,'/storage/'))return !str_contains($path,'..')&&is_file(public_path(ltrim($path,'/')))?url($path):asset('assets/images/demo-fallback.svg');
 if(str_starts_with($path,'images/')){if(str_contains($path,'..')||!is_file(public_path('assets/'.$path)))$path='images/demo-fallback.svg';}
 return asset('assets/'.ltrim($path,'/'));
}
function tse_image(?string $path):string {return tse_asset(str_starts_with((string)$path,'/storage/')?$path:'images/'.ltrim((string)$path,'/'));}
function tse_e(mixed $value):string{return htmlspecialchars((string)$value,ENT_QUOTES|ENT_SUBSTITUTE,'UTF-8');}
function tse_setting(string $key,$default=''){global $CMS_SETTINGS;return $CMS_SETTINGS[$key]??$default;}
function tse_layout(string $key):array{global $CMS_LAYOUT;return $CMS_LAYOUT[$key]??[];}
function tse_name():string{return tse_setting('title','The Software Engineers Ltd.');}
function tse_email():string{return tse_setting('emails',[])[0]??'';}
function tse_phone():string{return tse_setting('phones',[])[0]??'';}
function tse_place():string{return tse_setting('address','');}
function tse_service(string $slug):?array{global $TSE_SERVICES;return $TSE_SERVICES[$slug]??null;}
function tse_project(string $slug):?array{global $TSE_PROJECTS;foreach($TSE_PROJECTS as $p)if($p['slug']===$slug)return $p;return null;}
function tse_service_projects(string $slug):array{global $TSE_PROJECTS;$service=tse_service($slug);return array_values(array_filter($TSE_PROJECTS,fn($p)=>in_array($p['slug'],$service['projects']??[],true)));}
function tse_project_services(string $slug):array{global $TSE_SERVICES;return array_keys(array_filter($TSE_SERVICES,fn($s)=>in_array($slug,$s['projects']??[],true)));}
function tse_projects_url(string $service=''):string{return tse_page('projects').($service?'?service='.rawurlencode($service):'').'#project-catalog';}
function tse_link(array $r,string $prefix='link'):array{$type=$r[$prefix.'_type']??'page';$v=$r[$prefix.'_'.($type==='mega'?'page':$type)]??'';if(!\App\Support\Content::safeLink($v))return ['#',''];return [$type==='page'||$type==='mega'?tse_page($v):$v,$type==='page'||$type==='mega'?'':' target="_blank" rel="noopener noreferrer"'];}

function tse_whatsapp():?string {$n=preg_replace('/[^0-9]/','',(string)tse_setting('whatsapp_number'));if(!preg_match('/^[1-9][0-9]{7,14}$/',$n))return null;return 'https://wa.me/'.$n.'?text='.rawurlencode(tse_setting('whatsapp_message','Hello TSE, I would like to discuss a project.'));}
function tse_resource_link(?string $url):bool {return is_string($url)&&preg_match('~^(https?://[^\s]+|/(?:assets|storage)/[a-zA-Z0-9_./%-]+)$~i',$url)&&!str_contains($url,'..');}
