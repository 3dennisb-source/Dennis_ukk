<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class RegisterController extends Controller
{
    public function showRegistrationForm()
    {
        return view('auth.register');
    }

    public function register(Request $request)
    {
        $request->validate([
            'nis' => 'required|string|unique:siswa,nis',
            'username' => 'required|string|unique:siswa,username|min:3',
            'password' => 'required|string|min:6|confirmed',
            'nama_lengkap' => 'required|string|max:255',
            'kelas' => 'required|string',
            'jurusan' => 'required|string',
            'email' => 'nullable|email|unique:siswa,email',
            'no_telepon' => 'nullable|string|max:15',
            'alamat' => 'nullable|string|max:255',
        ]);

        try {
            DB::table('siswa')->insert([
                'nis' => $request->nis,
                'username' => $request->username,
                'password' => Hash::make($request->password),
                'nama_lengkap' => $request->nama_lengkap,
                'kelas' => $request->kelas,
                'jurusan' => $request->jurusan,
                'email' => $request->email,
                'no_telepon' => $request->no_telepon,
                'alamat' => $request->alamat,
                'status' => 'aktif',
                'created_at' => now(),
                'updated_at' => now(),
            ]);

            return redirect()->route('login.form')->with('success', 'Registrasi berhasil! Silakan login dengan akun Anda.');
            
        } catch (\Exception $e) {
            return back()->with('error', 'Terjadi kesalahan saat registrasi: ' . $e->getMessage())->withInput();
        }
    }
}
