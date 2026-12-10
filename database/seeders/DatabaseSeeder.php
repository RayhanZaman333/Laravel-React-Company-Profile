<?php
namespace Database\Seeders;
use Illuminate\Database\Seeder; use Illuminate\Support\Facades\DB; use App\Support\Registry;
class DatabaseSeeder extends Seeder { public function run():void { $data=json_decode(file_get_contents(__DIR__.'/content.json'),true,512,JSON_THROW_ON_ERROR); DB::transaction(function()use($data){foreach($data as $key=>$rows){foreach($rows as $row){foreach(Registry::get($key)['fields'] as $c=>$f)if($f['type']==='json'&&isset($row[$c]))$row[$c]=json_encode($row[$c],JSON_UNESCAPED_UNICODE);$row['created_at']=now();$row['updated_at']=now();DB::table($key)->insertOrIgnore($row);}}});}}
