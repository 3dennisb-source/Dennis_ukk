<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Insert default admin
        DB::table('admin')->insert([
            'username' => 'admin',
            'password' => Hash::make('admin1'),
            'nama_lengkap' => 'Administrator',
            'email' => 'admin@perpustakaan-smk.sch.id',
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        // Insert default kategori
        $kategori = [
            ['Teknologi', 'Buku tentang teknologi dan komputer'],
            ['Bahasa', 'Buku pelajaran bahasa'],
            ['Matematika', 'Buku pelajaran matematika'],
            ['Sains', 'Buku pelajaran sains dan IPA'],
            ['Sosial', 'Buku pelajaran IPS dan sosial'],
            ['Seni', 'Buku tentang seni dan budaya'],
            ['Novel', 'Buku novel dan fiksi'],
            ['Referensi', 'Buku referensi dan ensiklopedia']
        ];

        foreach ($kategori as $item) {
            DB::table('kategori_buku')->insert([
                'nama_kategori' => $item[0],
                'deskripsi' => $item[1],
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }

        // Insert sample buku
        $buku = [
            [
                'kode_buku' => 'BK001',
                'judul' => 'Pemrograman Web dengan Laravel',
                'pengarang' => 'Tim Pengembang Laravel',
                'penerbit' => 'Penerbit Informatika',
                'tahun_terbit' => 2023,
                'isbn' => '978-602-1234-567-8',
                'kategori_id' => 1,
                'jumlah_buku' => 5,
                'jumlah_tersedia' => 5,
                'rak' => 'A1',
                'deskripsi' => 'Buku panduan lengkap pemrograman web menggunakan framework Laravel',
                'status' => 'tersedia',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'kode_buku' => 'BK002',
                'judul' => 'Database MySQL untuk Pemula',
                'pengarang' => 'Ahli Database',
                'penerbit' => 'Penerbit Teknik',
                'tahun_terbit' => 2023,
                'isbn' => '978-602-1234-567-9',
                'kategori_id' => 1,
                'jumlah_buku' => 3,
                'jumlah_tersedia' => 3,
                'rak' => 'A2',
                'deskripsi' => 'Panduan lengkap database MySQL untuk pemula',
                'status' => 'tersedia',
                'created_at' => now(),
                'updated_at' => now(),
            ]
        ];

        foreach ($buku as $item) {
            DB::table('buku')->insert($item);
        }

        // Insert sample siswa
        DB::table('siswa')->insert([
            'nis' => '2024001',
            'username' => 'siswa1',
            'password' => Hash::make('siswa1'),
            'nama_lengkap' => 'Ahmad Rizki',
            'kelas' => 'XII RPL 1',
            'jurusan' => 'Rekayasa Perangkat Lunak',
            'email' => 'ahmad.rizki@smk.sch.id',
            'no_telepon' => '08123456789',
            'alamat' => 'Jl. Pendidikan No. 123',
            'status' => 'aktif',
            'created_at' => now(),
            'updated_at' => now(),
        ]);
    }
}
