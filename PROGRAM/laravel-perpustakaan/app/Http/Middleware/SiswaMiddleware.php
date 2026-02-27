<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Session;

class SiswaMiddleware
{
    public function handle(Request $request, Closure $next)
    {
        try {
            // Start session if not started
            if (!$request->session()->isStarted()) {
                $request->session()->start();
            }
            
            // Check if user is logged in
            if (!Session::has('user_id') || !Session::has('user_role')) {
                return redirect()->route('login')->with('info', 'Session expired. Silakan login kembali.');
            }

            // Check if user is siswa
            if (Session::get('user_role') !== 'siswa') {
                return redirect()->route('login')->with('error', 'Akses ditolak! Anda bukan siswa.');
            }

            return $next($request);
        } catch (\Exception $e) {
            return redirect()->route('login')->with('error', 'Session error. Silakan login kembali.');
        }
    }
}
