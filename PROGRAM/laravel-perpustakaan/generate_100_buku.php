<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Generate 100 Buku Baru\n";
echo "=====================\n";

// Cek jumlah buku saat ini
$currentCount = DB::table('buku')->count();
echo "Jumlah buku saat ini: " . $currentCount . "\n";

// Generate kategori jika belum ada
$categories = [
    ['nama_kategori' => 'Teknologi'],
    ['nama_kategori' => 'Bahasa'],
    ['nama_kategori' => 'Matematika'],
    ['nama_kategori' => 'Sains'],
    ['nama_kategori' => 'Sejarah'],
    ['nama_kategori' => 'Seni'],
    ['nama_kategori' => 'Olahraga'],
    ['nama_kategori' => 'Literatur'],
    ['nama_kategori' => 'Bisnis'],
    ['nama_kategori' => 'Agama']
];

foreach ($categories as $cat) {
    DB::table('kategori_buku')->updateOrInsert(
        ['nama_kategori' => $cat['nama_kategori']],
        $cat
    );
}

echo "Kategori tersedia: " . DB::table('kategori_buku')->count() . "\n";

// Data untuk generate buku
$judulTemplates = [
    'Panduan Belajar {subject} Tingkat {level}',
    '{subject} untuk Pemula',
    'Kamus {subject} Lengkap',
    'Ensiklopedia {subject} Modern',
    'Teori dan Praktik {subject}',
    '{subject} dalam Kehidupan Sehari-hari',
    'Mastering {subject} dari Dasar',
    '{subject} Konsep dan Aplikasi',
    'Pengantar {subject} Dasar',
    '{subject} Advanced Guide'
];

$pengarangList = [
    'Dr. Ahmad Wijaya, M.Kom.',
    'Prof. Budi Santoso, Ph.D.',
    'Ir. Citra Dewi, M.T.',
    'Dr. Eko Prasetyo, M.Si.',
    'Prof. Fitri Handayani, Ph.D.',
    'Ir. Gunawan Abadi, M.Eng.',
    'Dr. Hani Rahman, M.Kom.',
    'Prof. Indah Permata, Ph.D.',
    'Ir. Joko Susilo, M.T.',
    'Dr. Kusuma Wardani, M.Si.'
];

$penerbitList = [
    'Gramedia Pustaka Utama',
    'Erlangga',
    'Andi Offset',
    'Penerbit ITB',
    'UI Press',
    'Penerbit UGM',
    'PT. Remaja Rosdakarya',
    'Pustaka Media',
    'Elex Media Komputindo',
    'Penerbit Informatika'
];

$subjects = [
    'Pemrograman Web', 'Database', 'Jaringan Komputer', 'Algoritma', 'Struktur Data',
    'Matematika Diskrit', 'Statistika', 'Kalkulus', 'Geometri', 'Aljabar Linear',
    'Fisika Dasar', 'Kimia Organik', 'Biologi Molekuler', 'Astronomi', 'Geologi',
    'Sejarah Indonesia', 'Sejarah Dunia', 'Budaya Jawa', 'Seni Rupa', 'Musik Klasik',
    'Bahasa Indonesia', 'Bahasa Inggris', 'Bahasa Jepang', 'Bahasa Arab', 'Sastra',
    'Akuntansi', 'Manajemen', 'Ekonomi', 'Pemasaran', 'Kewirausahaan',
    'Olahraga', 'Kesehatan', 'Gizi', 'Psikologi', 'Pendidikan',
    'Agama Islam', 'Agama Kristen', 'Agama Katolik', 'Agama Hindu', 'Agama Buddha'
];

$levels = ['Dasar', 'Menengah', 'Lanjutan', 'Pakar', 'Mahir'];

// Generate 100 buku
$booksToGenerate = 100;
$insertedCount = 0;

echo "\nMenggenerate " . $booksToGenerate . " buku...\n";

for ($i = 1; $i <= $booksToGenerate; $i++) {
    // Generate kode buku unik
    $kodeBuku = 'BK' . str_pad(($currentCount + $i), 4, '0', STR_PAD_LEFT);
    
    // Random data
    $subject = $subjects[array_rand($subjects)];
    $level = $levels[array_rand($levels)];
    $template = $judulTemplates[array_rand($judulTemplates)];
    $judul = str_replace(['{subject}', '{level}'], [$subject, $level], $template);
    
    $pengarang = $pengarangList[array_rand($pengarangList)];
    $penerbit = $penerbitList[array_rand($penerbitList)];
    $tahunTerbit = rand(2015, 2024);
    $isbn = '978-' . rand(600000000, 999999999);
    
    // Random kategori
    $kategori = DB::table('kategori_buku')->inRandomOrder()->first();
    $kategoriId = $kategori ? $kategori->id : null;
    
    // Random jumlah buku
    $jumlahBuku = rand(1, 5);
    $jumlahTersedia = $jumlahBuku; // Semua buku tersedia awalnya
    
    // Random rak
    $rak = chr(65 + rand(0, 25)) . rand(1, 10);
    
    // Random deskripsi
    $deskripsi = "Buku ini membahas tentang " . strtolower($subject) . " secara mendalam dan komprehensif. " .
                 "Sangat cocok untuk pembaca yang ingin mempelajari " . strtolower($subject) . " dari tingkat " . strtolower($level) . ". " .
                 "Dilengkapi dengan contoh praktis dan studi kasus yang relevan.";
    
    try {
        // Insert buku
        DB::table('buku')->insert([
            'kode_buku' => $kodeBuku,
            'judul' => $judul,
            'pengarang' => $pengarang,
            'penerbit' => $penerbit,
            'tahun_terbit' => $tahunTerbit,
            'isbn' => $isbn,
            'kategori_id' => $kategoriId,
            'jumlah_buku' => $jumlahBuku,
            'jumlah_tersedia' => $jumlahTersedia,
            'rak' => $rak,
            'deskripsi' => $deskripsi,
            'status' => 'tersedia',
            'created_at' => now(),
            'updated_at' => now()
        ]);
        
        $insertedCount++;
        
        // Progress indicator
        if ($i % 10 == 0) {
            echo "Progress: " . $i . "/" . $booksToGenerate . " (" . round(($i/$booksToGenerate)*100, 1) . "%)\n";
        }
        
    } catch (\Exception $e) {
        echo "Error inserting buku " . $i . ": " . $e->getMessage() . "\n";
    }
}

echo "\n✅ Generate buku selesai!\n";
echo "Total buku yang berhasil ditambahkan: " . $insertedCount . "\n";

// Final count
$finalCount = DB::table('buku')->count();
echo "Total buku di database: " . $finalCount . "\n";

// Show distribution per kategori
echo "\nDistribusi buku per kategori:\n";
$kategoriCounts = DB::table('buku')
    ->join('kategori_buku', 'buku.kategori_id', '=', 'kategori_buku.id')
    ->select('kategori_buku.nama_kategori', DB::raw('count(*) as total'))
    ->groupBy('kategori_buku.nama_kategori')
    ->orderBy('total', 'desc')
    ->get();

foreach ($kategoriCounts as $count) {
    echo "- " . $count->nama_kategori . ": " . $count->total . " buku\n";
}

echo "\n🎉 Database buku sudah siap dengan " . $finalCount . " buku!\n";
