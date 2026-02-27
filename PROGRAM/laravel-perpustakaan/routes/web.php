<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\RegisterController;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\SiswaController;

// Login Routes
Route::get('/', [AuthController::class, 'loginForm'])->name('login');
Route::get('/login', [AuthController::class, 'loginForm'])->name('login.form');
Route::post('/login', [AuthController::class, 'login'])->name('login.post');

// Logout Routes (tanpa middleware untuk troubleshooting)
Route::get('/logout', [AuthController::class, 'logout'])->name('logout');
Route::post('/logout', [AuthController::class, 'logout'])->name('logout.post');

// Registration Routes
Route::get('/register', [RegisterController::class, 'showRegistrationForm'])->name('register.form');
Route::post('/register', [RegisterController::class, 'register'])->name('register.post');

// Admin Routes (Tanpa Middleware untuk Test)
Route::prefix('admin')->group(function () {
    Route::get('/dashboard', [AdminController::class, 'dashboard'])->name('admin.dashboard');
    Route::get('/kelola-buku', [AdminController::class, 'kelolaBuku'])->name('admin.buku');
    Route::post('/kelola-buku', [AdminController::class, 'storeBuku'])->name('admin.buku.store');
    Route::post('/upload-cover', [AdminController::class, 'uploadCover'])->name('admin.upload.cover');
    Route::get('/kelola-buku/{id}/edit', [AdminController::class, 'editBuku'])->name('admin.buku.edit');
    Route::put('/kelola-buku/{id}', [AdminController::class, 'updateBuku'])->name('admin.buku.update');
    Route::delete('/kelola-buku/{id}', [AdminController::class, 'deleteBuku'])->name('admin.buku.delete');
    Route::get('/kelola-anggota', [AdminController::class, 'kelolaAnggota'])->name('admin.anggota');
    Route::post('/kelola-anggota', [AdminController::class, 'storeAnggota'])->name('admin.anggota.store');
    Route::get('/kelola-anggota/{id}/edit', [AdminController::class, 'editAnggota'])->name('admin.anggota.edit');
    Route::put('/kelola-anggota/{id}', [AdminController::class, 'updateAnggota'])->name('admin.anggota.update');
    Route::delete('/kelola-anggota/{id}', [AdminController::class, 'deleteAnggota'])->name('admin.anggota.delete');
    Route::get('/laporan', [AdminController::class, 'transaksi'])->name('admin.laporan');
    Route::delete('/laporan/{id}', [AdminController::class, 'deleteLaporan'])->name('admin.laporan.delete');
    Route::get('/pengaturan', [AdminController::class, 'pengaturan'])->name('admin.pengaturan');
    Route::post('/pengaturan', [AdminController::class, 'storePengaturan'])->name('admin.pengaturan.store');
});

// Siswa Routes (Tanpa Middleware untuk Test)
Route::prefix('siswa')->group(function () {
    Route::get('/dashboard', [SiswaController::class, 'dashboard'])->name('siswa.dashboard');
    Route::get('/peminjaman', [SiswaController::class, 'peminjaman'])->name('siswa.peminjaman');
    Route::post('/peminjaman', [SiswaController::class, 'storePeminjaman'])->name('siswa.peminjaman.store');
    Route::get('/pengembalian', [SiswaController::class, 'pengembalian'])->name('siswa.pengembalian');
    Route::post('/kembalikan-buku/{id}', [SiswaController::class, 'kembalikanBuku'])->name('siswa.kembalikan.buku');
    Route::get('/riwayat', [SiswaController::class, 'riwayat'])->name('siswa.riwayat');
    Route::get('/profil', [SiswaController::class, 'profil'])->name('siswa.profil');
    Route::post('/profil', [SiswaController::class, 'updateProfil'])->name('siswa.profil.update');
});
