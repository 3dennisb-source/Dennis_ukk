<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Session;
use Illuminate\Support\Facades\DB;

class AdminController extends Controller
{
    public function dashboard()
    {
        $total_buku = DB::table('buku')->count();
        $total_siswa = DB::table('siswa')->where('status', 'aktif')->count();
        $total_peminjaman = DB::table('peminjaman')->count();
        $peminjaman_aktif = DB::table('peminjaman')->where('status', 'dipinjam')->count();
        
        return view('admin.dashboard', compact('total_buku', 'total_siswa', 'total_peminjaman', 'peminjaman_aktif'));
    }

    public function kelolaBuku()
    {
        $buku = DB::table('buku')
            ->leftJoin('kategori_buku', 'buku.kategori_id', '=', 'kategori_buku.id')
            ->select('buku.*', 'kategori_buku.nama_kategori')
            ->paginate(10);
            
        $kategori = DB::table('kategori_buku')->get();
            
        return view('admin.kelola_buku', compact('buku', 'kategori'));
    }

    public function storeBuku(Request $request)
    {
        $request->validate([
            'kode_buku' => 'required|string|unique:buku,kode_buku',
            'judul' => 'required|string',
            'pengarang' => 'required|string',
            'penerbit' => 'required|string',
            'tahun_terbit' => 'required|integer|min:1900|max:' . date('Y'),
            'isbn' => 'nullable|string|unique:buku,isbn',
            'kategori_id' => 'nullable|exists:kategori_buku,id',
            'jumlah_buku' => 'required|integer|min:1',
            'rak' => 'nullable|string',
            'deskripsi' => 'nullable|string',
            'cover_buku' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
        ]);

        DB::table('buku')->insert([
            'kode_buku' => $request->kode_buku,
            'judul' => $request->judul,
            'pengarang' => $request->pengarang,
            'penerbit' => $request->penerbit,
            'tahun_terbit' => $request->tahun_terbit,
            'isbn' => $request->isbn,
            'kategori_id' => $request->kategori_id,
            'jumlah_buku' => $request->jumlah_buku,
            'jumlah_tersedia' => $request->jumlah_buku,
            'rak' => $request->rak,
            'deskripsi' => $request->deskripsi,
            'status' => 'tersedia',
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        // Handle cover upload
        if ($request->hasFile('cover_buku')) {
            $image = $request->file('cover_buku');
            $imageName = time() . '_' . $image->getClientOriginalName();
            $image->move(public_path('uploads/covers'), $imageName);
            
            // Update the cover_buku field
            DB::table('buku')->where('kode_buku', $request->kode_buku)->update([
                'cover_buku' => $imageName
            ]);
        }

        return redirect()->route('admin.buku')->with('success', 'Buku berhasil ditambahkan!');
    }

    public function uploadCover(Request $request)
    {
        $request->validate([
            'buku_id' => 'required|exists:buku,id',
            'cover_buku' => 'required|image|mimes:jpeg,png,jpg,gif|max:2048',
        ]);

        try {
            // Get book info
            $buku = DB::table('buku')->where('id', $request->buku_id)->first();
            
            if (!$buku) {
                return back()->with('error', 'Buku tidak ditemukan!');
            }

            // Handle file upload
            if ($request->hasFile('cover_buku')) {
                $image = $request->file('cover_buku');
                $imageName = time() . '_' . $image->getClientOriginalName();
                $image->move(public_path('uploads/covers'), $imageName);
                
                // Delete old cover if exists
                if ($buku->cover_buku && file_exists(public_path('uploads/covers/' . $buku->cover_buku))) {
                    unlink(public_path('uploads/covers/' . $buku->cover_buku));
                }
                
                // Update book with new cover
                DB::table('buku')->where('id', $request->buku_id)->update([
                    'cover_buku' => $imageName,
                    'updated_at' => now()
                ]);
            }

            return back()->with('success', 'Cover buku "' . $buku->judul . '" berhasil diupload!');
            
        } catch (\Exception $e) {
            return back()->with('error', 'Terjadi kesalahan: ' . $e->getMessage());
        }
    }

    public function kelolaAnggota()
    {
        $siswa = DB::table('siswa')->paginate(10);
        return view('admin.kelola_anggota', compact('siswa'));
    }

    public function storeAnggota(Request $request)
    {
        $request->validate([
            'nis' => 'required|string|unique:siswa,nis',
            'username' => 'required|string|unique:siswa,username',
            'password' => 'required|string|min:6',
            'nama_lengkap' => 'required|string',
            'kelas' => 'required|string',
            'jurusan' => 'required|string',
            'email' => 'nullable|email|unique:siswa,email',
            'no_telepon' => 'nullable|string',
            'alamat' => 'nullable|string',
        ]);

        DB::table('siswa')->insert([
            'nis' => $request->nis,
            'username' => $request->username,
            'password' => bcrypt($request->password),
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

        return redirect()->route('admin.anggota')->with('success', 'Anggota berhasil ditambahkan!');
    }

    public function transaksi()
    {
        $peminjaman = DB::table('peminjaman')
            ->leftJoin('siswa', 'peminjaman.siswa_id', '=', 'siswa.id')
            ->leftJoin('buku', 'peminjaman.buku_id', '=', 'buku.id')
            ->select('peminjaman.*', 'siswa.nama_lengkap', 'siswa.kelas', 'buku.judul')
            ->paginate(10);
            
        return view('admin.laporan', compact('peminjaman'));
    }

    
    public function deleteLaporan($id)
    {
        try {
            // Get peminjaman data
            $peminjaman = DB::table('peminjaman')->where('id', $id)->first();
            
            if (!$peminjaman) {
                return back()->with('error', 'Data peminjaman tidak ditemukan!');
            }
            
            // Update buku status to available if book is still borrowed
            if ($peminjaman->status == 'dipinjam') {
                DB::table('buku')->where('id', $peminjaman->buku_id)->update([
                    'status' => 'tersedia',
                    'updated_at' => now(),
                ]);
            }
            
            // Delete peminjaman record
            DB::table('peminjaman')->where('id', $id)->delete();
            
            return redirect()->route('admin.laporan')->with('success', 'Laporan berhasil dihapus!');
            
        } catch (\Exception $e) {
            return back()->with('error', 'Terjadi kesalahan: ' . $e->getMessage());
        }
    }

    
    public function pengaturan()
    {
        // Get current settings from database
        $pengaturan = DB::table('pengaturan')->first();
        
        if (!$pengaturan) {
            // Create default settings if not exists
            $pengaturan = (object) [
                'nama_sekolah' => 'SMK Negeri 1 Jakarta',
                'alamat' => 'Jl. Pendidikan No. 123, Jakarta',
                'telepon' => '021-1234567',
                'email' => 'info@smkn1jakarta.sch.id',
                'maksimal_peminjaman' => 3,
                'lama_peminjaman' => 7,
                'denda_per_hari' => 1000,
                'denda_maksimal' => 10000,
                'notifikasi_email' => true,
                'backup_otomatis' => true,
                'maintenance_mode' => false
            ];
        }
        
        return view('admin.pengaturan', compact('pengaturan'));
    }

    public function storePengaturan(Request $request)
    {
        $request->validate([
            'nama_sekolah' => 'required|string|max:255',
            'alamat' => 'required|string',
            'telepon' => 'required|string|max:20',
            'email' => 'required|email|max:255',
            'maksimal_peminjaman' => 'required|integer|min:1|max:10',
            'lama_peminjaman' => 'required|integer|min:1|max:30',
        ]);

        try {
            // Update settings in database
            DB::table('pengaturan')->where('id', 1)->update([
                'nama_sekolah' => $request->nama_sekolah,
                'alamat' => $request->alamat,
                'telepon' => $request->telepon,
                'email' => $request->email,
                'maksimal_peminjaman' => $request->maksimal_peminjaman,
                'lama_peminjaman' => $request->lama_peminjaman,
                'notifikasi_email' => $request->has('notifikasi_email'),
                'backup_otomatis' => $request->has('backup_otomatis'),
                'maintenance_mode' => $request->has('maintenance_mode'),
                'updated_at' => now()
            ]);

            return redirect()->route('admin.pengaturan')->with('success', 'Pengaturan berhasil disimpan!');
            
        } catch (\Exception $e) {
            return back()->with('error', 'Terjadi kesalahan: ' . $e->getMessage())->withInput();
        }
    }

    public function editBuku($id)
    {
        $buku = DB::table('buku')->where('id', $id)->first();
        $kategori = DB::table('kategori_buku')->get();
        
        if (!$buku) {
            return redirect()->route('admin.buku')->with('error', 'Buku tidak ditemukan!');
        }
        
        return view('admin.edit_buku', compact('buku', 'kategori'));
    }

    public function updateBuku(Request $request, $id)
    {
        $request->validate([
            'kode_buku' => 'required|string|unique:buku,kode_buku,' . $id,
            'judul' => 'required|string',
            'pengarang' => 'required|string',
            'penerbit' => 'required|string',
            'tahun_terbit' => 'required|integer|min:1900|max:' . date('Y'),
            'isbn' => 'nullable|string|unique:buku,isbn,' . $id,
            'kategori_id' => 'nullable|exists:kategori_buku,id',
            'jumlah_buku' => 'required|integer|min:1',
            'rak' => 'nullable|string',
            'deskripsi' => 'nullable|string',
            'status' => 'required|in:tersedia,dipinjam,rusak,hilang',
        ]);

        // Get current book data
        $currentBook = DB::table('buku')->where('id', $id)->first();
        
        // Prepare update data
        $updateData = [
            'kode_buku' => $request->kode_buku,
            'judul' => $request->judul,
            'pengarang' => $request->pengarang,
            'penerbit' => $request->penerbit,
            'tahun_terbit' => $request->tahun_terbit,
            'isbn' => $request->isbn,
            'kategori_id' => $request->kategori_id,
            'jumlah_buku' => $request->jumlah_buku,
            'rak' => $request->rak,
            'deskripsi' => $request->deskripsi,
            'status' => $request->status,
            'updated_at' => now(),
        ];
        
        // Adjust jumlah_tersedia based on status change
        if ($request->status == 'hilang' || $request->status == 'rusak') {
            $updateData['jumlah_tersedia'] = 0;
        } elseif ($request->status == 'tersedia' && ($currentBook->status == 'hilang' || $currentBook->status == 'rusak')) {
            // If changing from hilang/rusak back to tersedia, restore available count
            $updateData['jumlah_tersedia'] = $request->jumlah_buku;
        } elseif ($request->status == 'dipinjam') {
            // If status is dipinjam, reduce available count by 1
            $updateData['jumlah_tersedia'] = max(0, $request->jumlah_buku - 1);
        } else {
            // For other cases, keep current jumlah_tersedia or set to jumlah_buku
            $updateData['jumlah_tersedia'] = $request->jumlah_buku;
        }

        DB::table('buku')->where('id', $id)->update($updateData);

        return redirect()->route('admin.buku')->with('success', 'Buku berhasil diperbarui!');
    }

    public function deleteBuku($id)
    {
        $buku = DB::table('buku')->where('id', $id)->first();
        
        if (!$buku) {
            return redirect()->route('admin.buku')->with('error', 'Buku tidak ditemukan!');
        }

        DB::table('buku')->where('id', $id)->delete();
        
        return redirect()->route('admin.buku')->with('success', 'Buku berhasil dihapus!');
    }

    public function editAnggota($id)
    {
        $siswa = DB::table('siswa')->where('id', $id)->first();
        
        if (!$siswa) {
            return redirect()->route('admin.anggota')->with('error', 'Anggota tidak ditemukan!');
        }
        
        return view('admin.edit_anggota', compact('siswa'));
    }

    public function updateAnggota(Request $request, $id)
    {
        $request->validate([
            'nis' => 'required|string|unique:siswa,nis,' . $id,
            'username' => 'required|string|unique:siswa,username,' . $id,
            'nama_lengkap' => 'required|string',
            'kelas' => 'required|string',
            'jurusan' => 'required|string',
            'email' => 'nullable|email|unique:siswa,email,' . $id,
            'no_telepon' => 'nullable|string',
            'alamat' => 'nullable|string',
            'status' => 'required|in:aktif,nonaktif',
        ]);

        $updateData = [
            'nis' => $request->nis,
            'username' => $request->username,
            'nama_lengkap' => $request->nama_lengkap,
            'kelas' => $request->kelas,
            'jurusan' => $request->jurusan,
            'email' => $request->email,
            'no_telepon' => $request->no_telepon,
            'alamat' => $request->alamat,
            'status' => $request->status,
            'updated_at' => now(),
        ];

        // Update password jika diisi
        if ($request->filled('password')) {
            $updateData['password'] = bcrypt($request->password);
        }

        DB::table('siswa')->where('id', $id)->update($updateData);

        return redirect()->route('admin.anggota')->with('success', 'Anggota berhasil diperbarui!');
    }

    public function deleteAnggota($id)
    {
        $siswa = DB::table('siswa')->where('id', $id)->first();
        
        if (!$siswa) {
            return redirect()->route('admin.anggota')->with('error', 'Anggota tidak ditemukan!');
        }

        DB::table('siswa')->where('id', $id)->delete();
        
        return redirect()->route('admin.anggota')->with('success', 'Anggota berhasil dihapus!');
    }
}
