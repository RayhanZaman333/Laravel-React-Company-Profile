<?php
namespace App\Http\Middleware;
use Illuminate\Http\Request;use Closure;use App\Support\Registry;
class RequireChangedPassword { function handle(Request $r,Closure $next){abort_unless($r->user()->status&&\Illuminate\Support\Facades\DB::table('roles')->where('id',$r->user()->role_id)->where('status',1)->exists(),403);abort_if($r->user()->must_change_password,403,'Change your initial password before continuing.');return $next($r);} }
