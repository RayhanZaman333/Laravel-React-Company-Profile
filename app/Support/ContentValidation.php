<?php
namespace App\Support;
class ContentValidation {
 static function check(string $k,array $v):void{
  $strings=function($a){return is_array($a)&&array_is_list($a)&&count($a)<=500&&count(array_filter($a,'is_string'))===count($a);};
  $tuple=function($a,int $n)use($strings){return is_array($a)&&array_is_list($a)&&count($a)<=500&&!array_filter($a,fn($r)=>!$strings($r)||count($r)!==$n);};
  foreach(['tags','proof','outcomes','usecases','process','keywords','phones','emails'] as $c)if(isset($v[$c]))abort_unless($strings($v[$c]),422,"$c must be a list of text values.");
  foreach(['focus','socials'] as $c)if(isset($v[$c]))abort_unless($tuple($v[$c],3),422,"$c must contain rows with three text values.");
  if(isset($v['socials']))foreach($v['socials'] as $r)abort_unless(Content::safeLink($r[2]),422,'Invalid social link.');
  if(isset($v['stories'])){abort_unless(is_array($v['stories'])&&array_is_list($v['stories']),422);foreach($v['stories'] as $r)abort_unless(is_array($r)&&count($r)===3&&is_string($r[0])&&is_string($r[1])&&$strings($r[2]),422,'Stories must contain [title, description, list of benefits].');}
  if(isset($v['technologies']))foreach($v['technologies'] as $r)abort_unless($strings($r),422,'Technology groups must contain text lists.');
  if(isset($v['emails']))foreach($v['emails'] as $email)abort_unless(filter_var($email,FILTER_VALIDATE_EMAIL),422,'Invalid contact email.');
  foreach(['link_url','secondary_url','link_file','secondary_file','link_page','secondary_page'] as $field)if(!empty($v[$field]))abort_unless(Content::safeLink($v[$field]),422,'Invalid link.');
  if($k==='website_settings'&&!empty($v['whatsapp_number']))abort_unless(preg_match('/^\+?[1-9][0-9]{7,14}$/',$v['whatsapp_number']),422,'Use an international WhatsApp number, e.g. +8801XXXXXXXXX.');
  if($k==='project_resources')foreach(['url','file'] as $c)if(!empty($v[$c]))abort_unless(preg_match('~^(https?://[^\s]+|/(?:storage|assets)/[a-zA-Z0-9_./%-]+)$~i',$v[$c])&&!str_contains($v[$c],'..'),422,'Invalid resource link.');
  if($k==='layout_settings')foreach(['header','footer','menu'] as $name)if(isset($v[$name]))abort_unless(is_array($v[$name]),422);
 }
}
