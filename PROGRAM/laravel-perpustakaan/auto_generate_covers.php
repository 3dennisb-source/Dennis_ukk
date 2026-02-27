<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Http;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Auto Generate Cover Buku Berdasarkan Judul\n";
echo "==========================================\n";

// Get all books without cover
$booksWithoutCover = DB::table('buku')
    ->where(function($query) {
        $query->whereNull('cover_buku')
              ->orWhere('cover_buku', '');
    })
    ->get();

echo "Jumlah buku tanpa cover: " . $booksWithoutCover->count() . "\n";

if ($booksWithoutCover->isEmpty()) {
    echo "✅ Semua buku sudah memiliki cover!\n";
    exit;
}

// Function to generate image from text
function generateTextImage($text, $filename) {
    $width = 400;
    $height = 600;
    
    // Create image
    $image = imagecreatetruecolor($width, $height);
    
    // Colors
    $bgColor = imagecolorallocate($image, 59, 130, 246); // Blue background
    $textColor = imagecolorallocate($image, 255, 255, 255); // White text
    $shadowColor = imagecolorallocate($image, 0, 0, 0); // Black shadow
    
    // Fill background
    imagefill($image, 0, 0, $bgColor);
    
    // Add book icon (simple rectangle)
    $iconX = $width / 2 - 40;
    $iconY = 50;
    imagefilledrectangle($image, $iconX, $iconY, $iconX + 80, $iconY + 100, $textColor);
    imagefilledrectangle($image, $iconX + 5, $iconY + 5, $iconX + 75, $iconY + 95, $bgColor);
    
    // Add title text
    $fontSize = 20;
    $fontAngle = 0;
    
    // Split long titles into multiple lines
    $words = explode(' ', $text);
    $lines = [];
    $currentLine = '';
    
    foreach ($words as $word) {
        $testLine = $currentLine ? $currentLine . ' ' . $word : $word;
        $bbox = imagettfbbox($fontSize, $fontAngle, 'arial.ttf', $testLine);
        
        if ($bbox['width'] > $width - 60) {
            if ($currentLine) {
                $lines[] = $currentLine;
                $currentLine = $word;
            }
        } else {
            $currentLine = $testLine;
        }
    }
    if ($currentLine) {
        $lines[] = $currentLine;
    }
    
    // Draw text lines
    $y = 200;
    $lineHeight = 30;
    
    foreach ($lines as $line) {
        if ($y > $height - 100) break;
        
        // Shadow
        imagettftext($image, $fontSize, $fontAngle, 12, $y + 2, $shadowColor, 'arial.ttf', $line);
        
        // Text
        imagettftext($image, $fontSize, $fontAngle, 10, $y, $textColor, 'arial.ttf', $line);
        
        $y += $lineHeight;
    }
    
    // Add "Perpustakaan SMK" text at bottom
    $footerText = "Perpustakaan SMK";
    $footerFontSize = 14;
    imagettftext($image, $footerFontSize, $fontAngle, 10, $height - 40, $textColor, 'arial.ttf', $footerText);
    
    // Save image
    $uploadsPath = public_path('uploads/covers');
    if (!is_dir($uploadsPath)) {
        mkdir($uploadsPath, 0755, true);
    }
    
    $fullPath = $uploadsPath . '/' . $filename;
    imagepng($image, $fullPath);
    imagedestroy($image);
    
    return $fullPath;
}

$processedCount = 0;
$errorCount = 0;

foreach ($booksWithoutCover as $book) {
    try {
        echo "Processing: " . $book->judul . " (ID: " . $book->id . ")\n";
        
        // Generate filename
        $filename = 'auto_cover_' . $book->id . '_' . time() . '.png';
        
        // Generate image
        $imagePath = generateTextImage($book->judul, $filename);
        
        if ($imagePath && file_exists($imagePath)) {
            // Update database
            DB::table('buku')
                ->where('id', $book->id)
                ->update([
                    'cover_buku' => $filename,
                    'updated_at' => now()
                ]);
            
            $processedCount++;
            echo "✅ Cover generated: " . $filename . "\n";
        } else {
            $errorCount++;
            echo "❌ Failed to generate cover for: " . $book->judul . "\n";
        }
        
    } catch (\Exception $e) {
        $errorCount++;
        echo "❌ Error processing book " . $book->id . ": " . $e->getMessage() . "\n";
    }
    
    echo "---\n";
}

echo "\n📊 Summary:\n";
echo "✅ Successfully processed: " . $processedCount . " books\n";
echo "❌ Errors: " . $errorCount . " books\n";

// Final check
$remainingWithoutCover = DB::table('buku')
    ->where(function($query) {
        $query->whereNull('cover_buku')
              ->orWhere('cover_buku', '');
    })
    ->count();

echo "📚 Books without cover: " . $remainingWithoutCover . "\n";

if ($processedCount > 0) {
    echo "\n🎉 Auto-generate cover buku selesai!\n";
    echo "Silakan refresh halaman admin untuk melihat hasilnya.\n";
} else {
    echo "\n⚠️ Tidak ada cover yang berhasil digenerate.\n";
    echo "Pastikan GD library dan font Arial tersedia.\n";
}
