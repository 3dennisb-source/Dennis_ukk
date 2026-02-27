<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('pengaturan', function (Blueprint $table) {
            $table->id();
            $table->string('nama_sekolah')->default('SMK Negeri 1 Jakarta');
            $table->text('alamat')->default('Jl. Pendidikan No. 123, Jakarta');
            $table->string('telepon')->default('021-1234567');
            $table->string('email')->default('info@smkn1jakarta.sch.id');
            $table->integer('maksimal_peminjaman')->default(3);
            $table->integer('lama_peminjaman')->default(7);
            $table->integer('denda_per_hari')->default(1000);
            $table->integer('denda_maksimal')->default(10000);
            $table->boolean('notifikasi_email')->default(true);
            $table->boolean('backup_otomatis')->default(true);
            $table->boolean('maintenance_mode')->default(false);
            $table->timestamps();
        });
        
        // Insert default settings
        DB::table('pengaturan')->insert([
            'nama_sekolah' => 'SMK Negeri 1 Jakarta',
            'alamat' => 'Jl. Pendidikan No. 123, Jakarta',
            'telepon' => '021-1234567',
            'email' => 'info@smkn1jakarta.sch.id',
            'maksimal_peminjaman' => 3,
            'lama_peminjaman' => 7,
            'denda_per_hari' => 1000,
            'denda_maksimal' => 10000,
            'notifikasi_email' => true,
            'backup_otomatis' => true,
            'maintenance_mode' => false,
            'created_at' => now(),
            'updated_at' => now()
        ]);
    }

    public function down(): void
    {
        Schema::dropIfExists('pengaturan');
    }
};
