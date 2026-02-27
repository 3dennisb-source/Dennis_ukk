<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Session;
use Carbon\Carbon;

class SiswaController extends Controller
{
    public function dashboard()
    {
        $user_id = Session::get('user_id');
        
        $total_peminjaman = DB::table('peminjaman')->where('siswa_id', $user_id)->count();
        $peminjaman_aktif = DB::table('peminjaman')->where('siswa_id', $user_id)->where('status', 'dipinjam')->count();
        
        return view('siswa.dashboard', compact('total_peminjaman', 'peminjaman_aktif'));
    }

    public function peminjaman()
    {
        $buku = DB::table('buku')->where('status', 'tersedia')->paginate(12);
        $kategori = DB::table('kategori_buku')->get();
        
        return view('siswa.peminjaman', compact('buku', 'kategori'));
    }

    public function storePeminjaman(Request $request)
    {
        $request->validate([
            'buku_id' => 'required|exists:buku,id',
            'tanggal_pinjam' => 'required|date',
            'tanggal_kembali' => 'required|date|after:tanggal_pinjam',
            'keterangan' => 'nullable|string',
        ]);

        $user_id = Session::get('user_id');
        $buku = DB::table('buku')->where('id', $request->buku_id)->first();

        // Check if book is available
        if ($buku->jumlah_tersedia <= 0) {
            return redirect()->back()->with('error', 'Buku tidak tersedia untuk dipinjam!');
        }

        // Generate kode peminjaman
        $kode_peminjaman = 'PJ' . date('YmdHis') . rand(100, 999);

        // Insert peminjaman
        DB::table('peminjaman')->insert([
            'kode_peminjaman' => $kode_peminjaman,
            'siswa_id' => $user_id,
            'buku_id' => $request->buku_id,
            'tanggal_pinjam' => $request->tanggal_pinjam,
            'tanggal_kembali' => $request->tanggal_kembali,
            'status' => 'dipinjam',
            'keterangan' => $request->keterangan,
            'admin_id' => null,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        // Update book stock
        DB::table('buku')->where('id', $request->buku_id)->update([
            'jumlah_tersedia' => $buku->jumlah_tersedia - 1,
            'updated_at' => now(),
        ]);

        return redirect()->route('siswa.peminjaman')->with('success', 'Buku berhasil dipinjam!');
    }

    public function pengembalian()
    {
        $user_id = Session::get('user_id');
        $peminjaman_aktif = DB::table('peminjaman')
            ->where('peminjaman.siswa_id', $user_id)
            ->where('peminjaman.status', 'dipinjam')
            ->leftJoin('buku', 'peminjaman.buku_id', '=', 'buku.id')
            ->select('peminjaman.*', 'buku.judul', 'buku.kode_buku')
            ->get();
            
        return view('siswa.pengembalian', compact('peminjaman_aktif'));
    }

    public function riwayat()
    {
        $user_id = Session::get('user_id');
        $riwayat = DB::table('peminjaman')
            ->where('peminjaman.siswa_id', $user_id)
            ->leftJoin('buku', 'peminjaman.buku_id', '=', 'buku.id')
            ->select('peminjaman.*', 'buku.judul')
            ->orderBy('peminjaman.created_at', 'desc')
            ->paginate(10);
            
        $total_peminjaman = DB::table('peminjaman')->where('siswa_id', $user_id)->count();
        
        return view('siswa.riwayat', compact('riwayat', 'total_peminjaman'));
    }

    public function profil()
    {
        $user_id = Session::get('user_id');
        $siswa = DB::table('siswa')->where('id', $user_id)->first();
        
        return view('siswa.profil', compact('siswa'));
    }

    public function updateProfil(Request $request)
    {
        try {
            $user_id = Session::get('user_id');
            
            // Validate input
            $request->validate([
                'email' => 'required|email',
                'no_telepon' => 'required|string|max:15',
                'alamat' => 'required|string|max:255',
                'password' => 'nullable|min:6|confirmed',
            ]);
            
            // Prepare update data
            $updateData = [
                'email' => $request->email,
                'no_telepon' => $request->no_telepon,
                'alamat' => $request->alamat,
                'updated_at' => now(),
            ];
            
            // Add password if provided
            if ($request->filled('password')) {
                $updateData['password'] = bcrypt($request->password);
            }
            
            // Update profile
            DB::table('siswa')->where('id', $user_id)->update($updateData);
            
            return redirect()->route('siswa.profil')->with('success', 'Profil berhasil diperbarui!');
            
        } catch (\Exception $e) {
            return back()->with('error', 'Terjadi kesalahan: ' . $e->getMessage())->withInput();
        }
    }

    public function kembalikanBuku($id)
    {
        try {
            // Get peminjaman data
            $peminjaman = DB::table('peminjaman')->where('id', $id)->first();
            
            if (!$peminjaman) {
                return back()->with('error', 'Data peminjaman tidak ditemukan!');
            }
            
            // Check if user owns this loan
            if ($peminjaman->siswa_id != Session::get('user_id')) {
                return back()->with('error', 'Akses ditolak!');
            }
            
            // Check if book is still borrowed
            if ($peminjaman->status != 'dipinjam') {
                return back()->with('error', 'Buku sudah dikembalikan!');
            }
            
            // Update peminjaman status
            DB::table('peminjaman')->where('id', $id)->update([
                'status' => 'dikembalikan',
                'tanggal_pengembalian' => now()->format('Y-m-d'),
                'updated_at' => now(),
            ]);
            
            // Update buku status to available
            DB::table('buku')->where('id', $peminjaman->buku_id)->update([
                'status' => 'tersedia',
                'updated_at' => now(),
            ]);
            
            return redirect()->route('siswa.pengembalian')->with('success', 'Buku berhasil dikembalikan!');
            
        } catch (\Exception $e) {
            return back()->with('error', 'Terjadi kesalahan: ' . $e->getMessage());
        }
    }
}
