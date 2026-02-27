<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Perbaikan Status Peminjaman\n";
echo "==========================\n";

// Cek semua status yang ada di tabel peminjaman
$statuses = DB::table('peminjaman')->select('status')->distinct()->get();
echo "Status yang ada saat ini di tabel peminjaman:\n";
foreach ($statuses as $status) {
    echo "- " . $status->status . "\n";
}

echo "\nMemperbaiki status 'terpinjam' menjadi 'dipinjam'...\n";

// Update status 'terpinjam' menjadi 'dipinjam'
$updated = DB::table('peminjaman')
    ->where('status', 'terpinjam')
    ->update(['status' => 'dipinjam']);

echo "Jumlah peminjaman yang diperbaiki: " . $updated . "\n";

// Update status 'tersedia' jika ada yang salah ketik (seharusnya tidak ada di peminjaman)
$updatedTersedia = DB::table('peminjaman')
    ->where('status', 'tersedia')
    ->update(['status' => 'dipinjam']); // Jika ada status tersedia, ubah jadi dipinjam

echo "Status 'tersedia' yang diperbaiki: " . $updatedTersedia . "\n";

echo "\nStatus setelah perbaikan:\n";
$statusesAfter = DB::table('peminjaman')->select('status')->distinct()->get();
foreach ($statusesAfter as $status) {
    echo "- " . $status->status . "\n";
}

echo "\nJumlah peminjaman per status:\n";
$counts = DB::table('peminjaman')
    ->select('status', DB::raw('count(*) as total'))
    ->groupBy('status')
    ->get();

foreach ($counts as $count) {
    echo "- " . $count->status . ": " . $count->total . " transaksi\n";
}

echo "\n✅ Perbaikan status peminjaman selesai!\n";
