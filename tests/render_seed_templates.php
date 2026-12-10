<?php
// Dependency-free smoke test of migrated public templates against the actual seed content.
namespace App\Support { class Content {static function safeLink($v){return true;}} }
namespace {
 error_reporting(E_ALL);set_error_handler(function($n,$s,$f,$l){throw new \ErrorException($s,0,$n,$f,$l);});
 define('ROOT',dirname(__DIR__));function resource_path($p){return ROOT.'/resources/'.$p;}function public_path($p){return ROOT.'/public/'.$p;}function url($p){return 'https://tsebd.com/'.ltrim($p,'/');}function asset($p){return url($p);}function csrf_token(){return 'test-token';}function config($p){return false;}function request(){return new class{function getBaseUrl(){return '';}};}
 require resource_path('legacy/layout/config.php');require resource_path('legacy/layout/components.php');
 $seed=json_decode(file_get_contents(ROOT.'/database/seeders/content.json'),true,512,JSON_THROW_ON_ERROR);
 $CMS_SETTINGS=$seed['website_settings'][0];$CMS_LAYOUT=$seed['layout_settings'][0];$CMS_SLIDES=$seed['hero_sliders'];$CMS_MENUS=$seed['website_menus'];$CMS_PAGES=array_column($seed['pages'],null,'template');$TSE_SECTORS=$seed['sectors'];$TSE_SERVICES=array_column($seed['services'],null,'slug');$TSE_PROJECTS=[];
 foreach($TSE_SERVICES as &$s)$s['projects']=[];unset($s);
 foreach($seed['projects'] as $p){$p['gallery']=array_values(array_filter($seed['project_images'],fn($x)=>$x['project_id']===$p['id']));$p['modules']=array_values(array_map(fn($x)=>[$x['title'],$x['description'],$x['icon']],array_filter($seed['project_features'],fn($x)=>$x['project_id']===$p['id'])));$p['scope']=array_column($p['modules'],0);foreach($TSE_SERVICES as &$s)if(in_array($s['id'],$p['service_ids']))$s['projects'][]=$p['slug'];unset($s);$TSE_PROJECTS[]=$p;}
 $routes=[];foreach($seed['pages'] as $p)if(!str_ends_with($p['template'],'-detail'))$routes[]=[$p['template'],$p['slug'],null,null];foreach($TSE_SERVICES as $s)$routes[]=['service-detail','services/'.$s['slug'],null,$s];foreach($TSE_PROJECTS as $p)$routes[]=['project-detail','projects/'.$p['slug'],$p,null];
 foreach($routes as [$view,$route,$project,$serviceDetail]){$CMS_PAGE=$CMS_PAGES[$view];$pageKey=$project?'projects':($serviceDetail?'services':$view);$pageTitle=$project['title']??$serviceDetail['title']??$CMS_PAGE['title'];$serviceMatch=$serviceDetail?['',$serviceDetail['slug']]:[];$formSuccess=false;$formError=null;ob_start();require resource_path('legacy/layout/header.php');require resource_path('legacy/pages/'.$view.'.php');require resource_path('legacy/layout/footer.php');$html=ob_get_clean();if(!str_contains($html,'<main')||!str_contains($html,'</html>'))throw new \Exception('Invalid template: '.$route);echo 'PASS '.$route.' ('.strlen($html).' bytes)'.PHP_EOL;}
 echo 'PASS '.count($routes).' source-template routes; framework and DOM assembly not exercised.'.PHP_EOL;
}
