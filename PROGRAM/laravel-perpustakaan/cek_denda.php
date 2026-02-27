<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Data Peminjaman dengan Denda:\n";
echo "================================\n";

$dendaList = DB::table('peminjaman')
    ->where('denda', '>', 0)
    ->join('siswa', 'peminjaman.siswa_id', '=', 'siswa.id')
    ->select('peminjaman.id', 'peminjaman.kode_peminjaman', 'siswa.nama_lengkap', 'peminjaman.denda', 'peminjaman.status')
    ->get();

if ($dendaList->isEmpty()) {
    echo "Tidak ada data denda.\n";
} else {
    foreach ($dendaList as $denda) {
        echo "ID: {$denda->id}\n";
        echo "Kode: {$denda->kode_peminjaman}\n";
        echo "Siswa: {$denda->nama_lengkap}\n";
        echo "Denda: Rp " . number_format($denda->denda, 0, ',', '.') . "\n";
        echo "Status: {$denda->status}\n";
        echo "--------------------------------\n";
    }
    
    echo "\nTotal denda: Rp " . number_format($dendaList->sum('denda'), 0, ',', '.') . "\n";
    echo "Jumlah transaksi: " . $dendaList->count() . "\n";
}
