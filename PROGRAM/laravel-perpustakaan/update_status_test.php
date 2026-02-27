<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Update Status Buku untuk Testing\n";
echo "=================================\n";

// Update beberapa buku untuk memiliki status yang berbeda
echo "Menambahkan data dengan status berbeda...\n";

// Update 3 buku menjadi dipinjam
DB::table('buku')
    ->where('status', 'tersedia')
    ->limit(3)
    ->update(['status' => 'dipinjam']);

// Update 1 buku menjadi rusak
DB::table('buku')
    ->where('status', 'tersedia')
    ->limit(1)
    ->update(['status' => 'rusak']);

echo "Status buku setelah update:\n";
$counts = DB::table('buku')
    ->select('status', DB::raw('count(*) as total'))
    ->groupBy('status')
    ->get();

foreach ($counts as $count) {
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
        'rusak' => '🔴',
        'hilang' => '⚫',
        default => '❓'
    };
    echo $statusColor . " " . $book->kode_buku . " - " . $book->judul . " (" . $book->status . ")\n";
}

echo "\n✅ Update status buku selesai!\n";
