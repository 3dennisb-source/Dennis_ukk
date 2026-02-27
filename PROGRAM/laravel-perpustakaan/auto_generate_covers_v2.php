<?php

require_once 'vendor/autoload.php';

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Http;

// Bootstrap Laravel
$app = require_once 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "Auto Generate Cover Buku (API Method)\n";
echo "=====================================\n";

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

// Function to generate placeholder image using Lorem Picsum
function generatePlaceholderImage($bookId, $title) {
    $width = 400;
    $height = 600;
    
    // Generate random seed based on book ID for consistency
    $seed = $bookId + 1000;
    
    // Use Lorem Picsum for random book covers
    $imageUrl = "https://picsum.photos/seed/book{$seed}/{$width}/{$height}.jpg";
    
    // Try to download image
    try {
        $imageData = file_get_contents($imageUrl, false, stream_context_create([
            'http' => [
                'timeout' => 10,
                'user_agent' => 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
            ]
        ]));
        
        if ($imageData !== false) {
            $filename = 'auto_cover_' . $bookId . '_' . time() . '.jpg';
            $uploadsPath = public_path('uploads/covers');
            
            if (!is_dir($uploadsPath)) {
                mkdir($uploadsPath, 0755, true);
            }
            
            $fullPath = $uploadsPath . '/' . $filename;
            
            if (file_put_contents($fullPath, $imageData)) {
                return $filename;
            }
        }
    } catch (Exception $e) {
        echo "Error downloading image for book {$bookId}: " . $e->getMessage() . "\n";
    }
    
    return null;
}

// Function to create simple SVG placeholder
function createSvgPlaceholder($bookId, $title) {
    $filename = 'auto_cover_' . $bookId . '_' . time() . '.svg';
    $uploadsPath = public_path('uploads/covers');
    
    if (!is_dir($uploadsPath)) {
        mkdir($uploadsPath, 0755, true);
    }
    
    $fullPath = $uploadsPath . '/' . $filename;
    
    // Create SVG with book title
    $titleLines = explode(' ', $title, 3); // Max 3 words per line
    $svgContent = '<svg width="400" height="600" xmlns="http://www.w3.org/2000/svg">
        <rect width="400" height="600" fill="#3B82F6"/>
        <rect x="20" y="20" width="360" height="560" fill="#ffffff" rx="10"/>
        <rect x="40" y="40" width="320" height="120" fill="#f0f0f0" rx="5"/>
        <text x="200" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#666666">
            📚
        </text>';
    
    // Add title lines
    $y = 200;
    foreach ($titleLines as $i => $line) {
        if ($i >= 3) break;
        $svgContent .= '<text x="200" y="' . $y . '" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#333333">';
        $svgContent .= htmlspecialchars(substr($line, 0, 25)); // Max 25 chars per line
        $svgContent .= '</text>';
        $y += 30;
    }
    
    $svgContent .= '
        <rect x="40" y="500" width="320" height="60" fill="#3B82F6" rx="5"/>
        <text x="200" y="535" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">
            Perpustakaan SMK
        </text>
    </svg>';
    
    file_put_contents($fullPath, $svgContent);
    return $filename;
}

$processedCount = 0;
$errorCount = 0;

foreach ($booksWithoutCover as $book) {
    try {
        echo "Processing: " . $book->judul . " (ID: " . $book->id . ")\n";
        
        // Try to download from API first
        $filename = generatePlaceholderImage($book->id, $book->judul);
        
        // If API fails, create SVG placeholder
        if (!$filename) {
            echo "API failed, creating SVG placeholder...\n";
            $filename = createSvgPlaceholder($book->id, $book->judul);
        }
        
        if ($filename && file_exists(public_path('uploads/covers/' . $filename))) {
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
    
    // Add small delay to avoid rate limiting
    usleep(100000); // 0.1 second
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
    echo "Cover yang di-generate:\n";
    echo "- API: Random images dari Picsum Photos\n";
    echo "- Fallback: SVG placeholders dengan judul buku\n";
} else {
    echo "\n⚠️ Tidak ada cover yang berhasil digenerate.\n";
}
