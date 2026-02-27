<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Struktur Tabel Buku:\n";
echo "========================\n";

$columns = DB::select('DESCRIBE buku');

foreach ($columns as $col) {
    echo $col->Field . ' - ' . $col->Type . ' (' . $col->Null . ', ' . $col->Key . ', ' . $col->Default . ")\n";
}

echo "\nCek apakah ada kolom gambar:\n";
$hasImage = false;
foreach ($columns as $col) {
    if (strpos($col->Field, 'gambar') !== false || strpos($col->Field, 'image') !== false || strpos($col->Field, 'foto') !== false) {
        echo "✅ Ditemukan kolom gambar: " . $col->Field . "\n";
        $hasImage = true;
    }
}

if (!$hasImage) {
    echo "❌ Tidak ada kolom gambar. Perlu ditambahkan.\n";
}
