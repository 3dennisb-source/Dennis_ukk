<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // Hapus kolom denda dari tabel peminjaman
        Schema::table('peminjaman', function (Blueprint $table) {
            $table->dropColumn('denda');
        });
    }

    public function down(): void
    {
        // Restore kolom denda jika rollback
        Schema::table('peminjaman', function (Blueprint $table) {
            $table->integer('denda')->default(0)->after('tanggal_kembali');
        });
    }
};
