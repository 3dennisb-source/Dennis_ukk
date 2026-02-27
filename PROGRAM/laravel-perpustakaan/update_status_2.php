<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Update Status Buku Menjadi 2 Status Saja\n";
echo "========================================\n";

// Status sebelum diupdate
echo "Status sebelum diupdate:\n";
$beforeCounts = DB::table('buku')
    ->select('status', DB::raw('count(*) as total'))
    ->groupBy('status')
    ->get();

foreach ($beforeCounts as $count) {
    echo "- " . $count->status . ": " . $count->total . " buku\n";
}

echo "\nMengubah status 'rusak' dan 'hilang' menjadi 'tersedia'...\n";

// Update semua buku dengan status 'rusak' menjadi 'tersedia'
$updatedRusak = DB::table('buku')
    ->where('status', 'rusak')
    ->update(['status' => 'tersedia']);

echo "Status 'rusak' yang diubah: " . $updatedRusak . " buku\n";

// Update semua buku dengan status 'hilang' menjadi 'tersedia'
$updatedHilang = DB::table('buku')
    ->where('status', 'hilang')
    ->update(['status' => 'tersedia']);

echo "Status 'hilang' yang diubah: " . $updatedHilang . " buku\n";

echo "\nStatus setelah diupdate:\n";
$afterCounts = DB::table('buku')
    ->select('status', DB::raw('count(*) as total'))
    ->groupBy('status')
    ->get();

foreach ($afterCounts as $count) {
    echo "- " . $count->status . ": " . $count->total . " buku\n";
}

echo "\nDetail buku per status:\n";

// Tampilkan detail buku
$books = DB::table('buku')
    ->select('id', 'kode_buku', 'judul', 'status')
    ->get();

foreach ($books as $book) {
    $statusColor = match($book->status) {
        'tersedia' => '🟢',
        'dipinjam' => '🟡',
        default => '❓'
    };
    echo $statusColor . " " . $book->kode_buku . " - " . $book->judul . " (" . $book->status . ")\n";
}

echo "\n✅ Update status buku selesai!\n";
echo "Hanya ada 2 status: Tersedia dan Dipinjam\n";
