<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Perbaikan Status Buku\n";
echo "====================\n";

// Cek semua status yang ada di tabel buku
$statuses = DB::table('buku')->select('status')->distinct()->get();
echo "Status yang ada saat ini:\n";
foreach ($statuses as $status) {
    echo "- " . $status->status . "\n";
}

echo "\nMemperbaiki status 'terpinjam' menjadi 'dipinjam'...\n";

// Update status 'terpinjam' menjadi 'dipinjam'
$updated = DB::table('buku')
    ->where('status', 'terpinjam')
    ->update(['status' => 'dipinjam']);

echo "Jumlah buku yang diperbaiki: " . $updated . "\n";

// Update status 'tersedia' jika ada yang salah ketik
$updatedTersedia = DB::table('buku')
    ->where('status', 'tersedia')
    ->update(['status' => 'tersedia']);

echo "Status 'tersedia' sudah benar: " . $updatedTersedia . "\n";

// Update status 'hilang' jika ada
$updatedHilang = DB::table('buku')
    ->where('status', 'hilang')
    ->update(['status' => 'hilang']);

echo "Status 'hilang' sudah benar: " . $updatedHilang . "\n";

// Update status 'rusak' jika ada
$updatedRusak = DB::table('buku')
    ->where('status', 'rusak')
    ->update(['status' => 'rusak']);

echo "Status 'rusak' sudah benar: " . $updatedRusak . "\n";

echo "\nStatus setelah perbaikan:\n";
$statusesAfter = DB::table('buku')->select('status')->distinct()->get();
foreach ($statusesAfter as $status) {
    echo "- " . $status->status . "\n";
}

echo "\nJumlah buku per status:\n";
$counts = DB::table('buku')
    ->select('status', DB::raw('count(*) as total'))
    ->groupBy('status')
    ->get();

foreach ($counts as $count) {
    echo "- " . $count->status . ": " . $count->total . " buku\n";
}

echo "\n✅ Perbaikan status buku selesai!\n";
