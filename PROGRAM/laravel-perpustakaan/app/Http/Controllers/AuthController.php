<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Session;
use Illuminate\Support\Facades\DB;

class AuthController extends Controller
{
    public function loginForm()
    {
        return view('auth.login');
    }

    public function login(Request $request)
    {
        $request->validate([
            'username' => 'required|string',
            'password' => 'required|string',
            'role' => 'required|in:admin,siswa'
        ]);

        $username = $request->username;
        $password = $request->password;
        $role = $request->role;

        if ($role == 'admin') {
            $user = DB::table('admin')->where('username', $username)->first();
        } else {
            $user = DB::table('siswa')->where('username', $username)->where('status', 'aktif')->first();
        }

        if ($user && password_verify($password, $user->password)) {
            // Start session if not started
            if (!$request->session()->isStarted()) {
                $request->session()->start();
            }
            
            // Clear any existing session data
            $request->session()->flush();
            
            // Regenerate session ID untuk security
            $request->session()->regenerate(true);
            
            // Set session data
            $request->session()->put('user_id', $user->id);
            $request->session()->put('username', $user->username);
            $request->session()->put('nama_lengkap', $user->nama_lengkap);
            $request->session()->put('user_role', $role);
            
            if ($role == 'siswa') {
                $request->session()->put('nis', $user->nis);
                $request->session()->put('kelas', $user->kelas);
                $request->session()->put('jurusan', $user->jurusan);
            }
            
            // Save session
            $request->session()->save();

            if ($role == 'admin') {
                return redirect()->route('admin.dashboard');
            } else {
                return redirect()->route('siswa.dashboard');
            }
        } else {
            return back()->with('error', 'Username atau password salah!');
        }
    }

    public function logout(Request $request)
    {
        try {
            // Start session if not started
            if (!$request->session()->isStarted()) {
                $request->session()->start();
            }
            
            // Clear all session data
            $request->session()->flush();
            
            // Invalidate session and regenerate ID
            $request->session()->invalidate();
            
            // Regenerate CSRF token
            $request->session()->regenerateToken();
            
            return redirect()->route('login')->with('success', 'Anda telah berhasil logout!');
            
        } catch (\Exception $e) {
            // If anything fails, just redirect to login
            return redirect()->route('login')->with('success', 'Anda telah berhasil logout!');
        }
    }
}
