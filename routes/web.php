<?php
use Illuminate\Support\Facades\Route; use Illuminate\Http\Request; use App\Http\Controllers\{AuthController,SystemController,ChatController,SiteController}; use App\Support\Registry;
Route::view('/admin','admin')->name('login');
Route::prefix('cms')->group(function(){
 Route::get('me',[AuthController::class,'me']);Route::get('captcha',[AuthController::class,'captcha'])->middleware('throttle:30,1');Route::post('login',[AuthController::class,'login'])->middleware('throttle:8,1');
 Route::middleware('auth')->group(function(){Route::post('logout',[AuthController::class,'logout']);Route::put('profile',[AuthController::class,'profile']);Route::post('profile/picture',[AuthController::class,'picture']);Route::put('password',[AuthController::class,'password']);
 Route::middleware(\App\Http\Middleware\RequireChangedPassword::class)->group(function(){
 Route::get('metadata',[SystemController::class,'metadata']);Route::get('dashboard',[SystemController::class,'dashboard']);Route::post('upload',[SystemController::class,'upload']);Route::get('backup',[SystemController::class,'backup']);Route::post('logs/delete',[SystemController::class,'deleteLogs']);Route::get('chat/{id}',[ChatController::class,'inbox']);Route::post('chat/{id}',[ChatController::class,'reply']);
 foreach(Registry::all() as $key=>$m){$controller='App\\Http\\Controllers\\Cms\\'.$m['model'].'Controller';Route::get('records/'.$key,[$controller,'index']);Route::post('records/'.$key,[$controller,'store']);Route::get('records/'.$key.'/{id}',[$controller,'show']);Route::put('records/'.$key.'/{id}',[$controller,'update']);Route::delete('records/'.$key.'/{id}',[$controller,'destroy']);}
 });});});
Route::get('/site/chat',[ChatController::class,'history'])->middleware('throttle:90,1');Route::post('/site/chat',[ChatController::class,'send'])->middleware('throttle:15,1');Route::post('/site/enquiry',[ChatController::class,'enquiry'])->middleware('throttle:5,1');Route::get('/sitemap.xml',[SiteController::class,'sitemap']);Route::get('/robots.txt',[SiteController::class,'robots']);Route::get('/{path?}',[SiteController::class,'show'])->where('path','.*');
