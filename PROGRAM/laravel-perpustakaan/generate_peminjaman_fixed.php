<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Carbon\Carbon;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Fixing denda calculations and regenerating data...\n";

// Clear existing peminjaman data
DB::table('peminjaman')->delete();
echo "Cleared existing peminjaman data\n";

// Get existing data
$siswa = DB::table('siswa')->pluck('id')->toArray();
$buku = DB::table('buku')->pluck('id')->toArray();
$admin = DB::table('admin')->pluck('id')->toArray();

if (empty($siswa) || empty($buku) || empty($admin)) {
    echo "Error: Missing required data (siswa, buku, or admin)\n";
    exit(1);
}

echo "Found " . count($siswa) . " siswa, " . count($buku) . " buku, " . count($admin) . " admin\n";

// Generate 100 peminjaman records
for ($i = 1; $i <= 100; $i++) {
    // Generate unique kode peminjaman
    $kode_peminjaman = 'PJ' . date('Ym') . str_pad($i, 4, '0', STR_PAD_LEFT);
    
    // Random selection
    $siswa_id = $siswa[array_rand($siswa)];
    $buku_id = $buku[array_rand($buku)];
    $admin_id = $admin[array_rand($admin)];
    
    // Random dates within last 3 months
    $tanggal_pinjam = Carbon::now()->subDays(rand(1, 90))->format('Y-m-d');
    $tanggal_kembali = Carbon::parse($tanggal_pinjam)->addDays(7)->format('Y-m-d');
    
    // Random status
    $statuses = ['dipinjam', 'dikembalikan', 'terlambat'];
    $status = $statuses[array_rand($statuses)];
    
    // Set tanggal_pengembalian and denda based on status
    $tanggal_pengembalian = null;
    $denda = 0;
    
    if ($status === 'dikembalikan') {
        // Returned on time or early
        $tanggal_pengembalian = Carbon::parse($tanggal_pinjam)->addDays(rand(1, 7))->format('Y-m-d');
        $denda = 0;
    } elseif ($status === 'terlambat') {
        // Returned after due date
        $hari_terlambat = rand(1, 30);
        $tanggal_pengembalian = Carbon::parse($tanggal_kembali)->addDays($hari_terlambat)->format('Y-m-d');
        $denda = $hari_terlambat * 1000; // 1000 per day
    }
    // For 'dipinjam' status, tanggal_pengembalian remains null and denda = 0
    
    // Random keterangan
    $keterangans = [
        'Buku dipinjam untuk keperluan belajar',
        'Pinjaman untuk tugas sekolah',
        'Referensi untuk penelitian',
        'Bacaan tambahan',
        'Persiapan ujian',
        'Materi pelajaran',
        null
    ];
    $keterangan = $keterangans[array_rand($keterangans)];
    
    try {
        DB::table('peminjaman')->insert([
            'kode_peminjaman' => $kode_peminjaman,
            'siswa_id' => $siswa_id,
            'buku_id' => $buku_id,
            'tanggal_pinjam' => $tanggal_pinjam,
            'tanggal_kembali' => $tanggal_kembali,
            'tanggal_pengembalian' => $tanggal_pengembalian,
            'status' => $status,
            'denda' => $denda,
            'keterangan' => $keterangan,
            'admin_id' => $admin_id,
            'created_at' => now(),
            'updated_at' => now(),
        ]);
        
        echo "Created record $i: $kode_peminjaman - $status (Denda: Rp " . number_format($denda, 0, ',', '.') . ")\n";
        
    } catch (\Exception $e) {
        echo "Error creating record $i: " . $e->getMessage() . "\n";
    }
}

echo "\n✅ Successfully generated 100 peminjaman records!\n";

// Show summary
$total_peminjaman = DB::table('peminjaman')->count();
$dipinjam = DB::table('peminjaman')->where('status', 'dipinjam')->count();
$dikembalikan = DB::table('peminjaman')->where('status', 'dikembalikan')->count();
$terlambat = DB::table('peminjaman')->where('status', 'terlambat')->count();
$total_denda = DB::table('peminjaman')->sum('denda');

echo "\n📊 Summary:\n";
echo "Total Peminjaman: $total_peminjaman\n";
echo "Status Dipinjam: $dipinjam\n";
echo "Status Dikembalikan: $dikembalikan\n";
echo "Status Terlambat: $terlambat\n";
echo "Total Denda: Rp " . number_format($total_denda, 0, ',', '.') . "\n";

// Show sample records
echo "\n📋 Sample Records:\n";
$sample = DB::table('peminjaman')
    ->join('siswa', 'peminjaman.siswa_id', '=', 'siswa.id')
    ->join('buku', 'peminjaman.buku_id', '=', 'buku.id')
    ->select('peminjaman.kode_peminjaman', 'siswa.nama_lengkap', 'buku.judul', 'peminjaman.status', 'peminjaman.denda')
    ->limit(5)
    ->get();

foreach ($sample as $record) {
    echo "- {$record->kode_peminjaman}: {$record->nama_lengkap} - {$record->judul} ({$record->status}, Denda: Rp " . number_format($record->denda, 0, ',', '.') . ")\n";
}
