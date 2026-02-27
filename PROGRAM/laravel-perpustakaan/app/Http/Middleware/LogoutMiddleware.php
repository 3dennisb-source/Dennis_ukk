<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Session;

class LogoutMiddleware
{
    public function handle(Request $request, Closure $next)
    {
        try {
            // Check if session is started and has user_id
            if (!$request->session()->isStarted()) {
                $request->session()->start();
            }
            
            // Check if user is logged in (either admin or siswa)
            if (!Session::has('user_id')) {
                return redirect()->route('login')->with('info', 'Session telah berakhir. Silakan login kembali.');
            }

            return $next($request);
        } catch (\Exception $e) {
            // Handle session errors gracefully
            return redirect()->route('login')->with('error', 'Session error. Silakan login kembali.');
        }
    }
}
