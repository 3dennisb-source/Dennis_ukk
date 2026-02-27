<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Session;

class AdminMiddleware
{
    public function handle(Request $request, Closure $next)
    {
        try {
            // Start session if not started
            if (!$request->session()->isStarted()) {
                $request->session()->start();
            }
            
            // Check if user is logged in
            if (!Session::has('user_id')) {
                return redirect()->route('login')->with('info', 'Session expired. Silakan login kembali.');
            }

            // Check if user is admin
            if (Session::get('user_role') !== 'admin') {
                return redirect()->route('login')->with('error', 'Akses ditolak! Anda bukan admin.');
            }

            return $next($request);
        } catch (\Exception $e) {
            return redirect()->route('login')->with('error', 'Session error. Silakan login kembali.');
        }
    }
}
