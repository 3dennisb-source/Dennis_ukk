@extends('layouts.siswa')

@section('title', 'Dashboard')
@section('header_title', 'Dashboard')

@section('content')
<!-- Stats Cards -->
<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-6">
    <!-- Total Peminjaman -->
    <div class="bg-white rounded-lg shadow-md p-6">
        <div class="flex items-center">
            <div class="p-3 bg-orange-100 rounded-full">
                <i class="fas fa-book text-orange-600 text-xl"></i>
            </div>
            <div class="ml-4">
                <p class="text-sm text-gray-600">Total Peminjaman</p>
                <p class="text-2xl font-bold text-gray-800">{{ $total_peminjaman }}</p>
            </div>
        </div>
    </div>
    
    <!-- Peminjaman Aktif -->
    <div class="bg-white rounded-lg shadow-md p-6">
        <div class="flex items-center">
            <div class="p-3 bg-orange-100 rounded-full">
                <i class="fas fa-hand-holding text-orange-600 text-xl"></i>
            </div>
            <div class="ml-4">
                <p class="text-sm text-gray-600">Sedang Dipinjam</p>
                <p class="text-2xl font-bold text-gray-800">{{ $peminjaman_aktif }}</p>
            </div>
        </div>
    </div>
    
    </div>

<!-- Welcome Card -->
<div class="bg-gradient-to-r from-orange-500 to-orange-600 rounded-lg shadow-lg p-6 text-white mb-6">
    <div class="flex items-center justify-between">
        <div>
            <h3 class="text-xl font-bold mb-2">Selamat Datang, {{ session('nama_lengkap') }}!</h3>
            <p class="text-orange-100">Selamat datang di sistem perpustakaan digital SMK</p>
            <p class="text-sm text-orange-200 mt-2">
                <i class="fas fa-graduation-cap mr-1"></i>
                {{ session('kelas') }} - {{ session('jurusan') }}
            </p>
        </div>
        <div class="p-3 bg-white bg-opacity-20 rounded-full">
            <i class="fas fa-book-reader text-3xl"></i>
        </div>
    </div>
</div>

<!-- Quick Actions -->
<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
    <div class="bg-white rounded-lg shadow-md p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-4">
            <i class="fas fa-book-reader mr-2 text-orange-600"></i>
            Pinjam Buku
        </h3>
        <p class="text-gray-600 mb-4">Jelajahi dan pinjam buku yang tersedia</p>
        <a href="{{ route('siswa.peminjaman') }}" class="bg-orange-600 text-white px-4 py-2 rounded-md hover:bg-orange-700 transition duration-200 inline-block">
            <i class="fas fa-arrow-right mr-2"></i>
            Pinjam Buku Sekarang
        </a>
    </div>
    
    <div class="bg-white rounded-lg shadow-md p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-4">
            <i class="fas fa-history mr-2 text-orange-600"></i>
            Riwayat Peminjaman
        </h3>
        <p class="text-gray-600 mb-4">Lihat riwayat peminjaman buku</p>
        <a href="{{ route('siswa.riwayat') }}" class="bg-orange-600 text-white px-4 py-2 rounded-md hover:bg-orange-700 transition duration-200 inline-block">
            <i class="fas fa-arrow-right mr-2"></i>
            Lihat Riwayat
        </a>
    </div>
</div>
@endsection
