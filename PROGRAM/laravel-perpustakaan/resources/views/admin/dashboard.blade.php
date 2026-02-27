@extends('layouts.admin')

@section('title', 'Dashboard')
@section('header_title', 'Dashboard')

@section('content')
<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-6">
    <!-- Total Buku -->
    <div class="bg-white rounded-lg shadow-md p-6">
        <div class="flex items-center">
            <div class="p-3 bg-orange-100 rounded-full">
                <i class="fas fa-book text-orange-600 text-xl"></i>
            </div>
            <div class="ml-4">
                <p class="text-sm text-gray-600">Total Buku</p>
                <p class="text-2xl font-bold text-gray-800">{{ $total_buku }}</p>
            </div>
        </div>
    </div>
    
    <!-- Total Siswa -->
    <div class="bg-white rounded-lg shadow-md p-6">
        <div class="flex items-center">
            <div class="p-3 bg-orange-100 rounded-full">
                <i class="fas fa-users text-orange-600 text-xl"></i>
            </div>
            <div class="ml-4">
                <p class="text-sm text-gray-600">Total Siswa</p>
                <p class="text-2xl font-bold text-gray-800">{{ $total_siswa }}</p>
            </div>
        </div>
    </div>
    
    <!-- Total Peminjaman -->
    <div class="bg-white rounded-lg shadow-md p-6">
        <div class="flex items-center">
            <div class="p-3 bg-orange-100 rounded-full">
                <i class="fas fa-exchange-alt text-orange-600 text-xl"></i>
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
                <p class="text-sm text-gray-600">Peminjaman Aktif</p>
                <p class="text-2xl font-bold text-gray-800">{{ $peminjaman_aktif }}</p>
            </div>
        </div>
    </div>
</div>

<!-- Welcome Card -->
<div class="bg-gradient-to-r from-orange-500 to-orange-600 rounded-lg shadow-lg p-6 text-white">
    <div class="flex items-center justify-between">
        <div>
            <h3 class="text-xl font-bold mb-2">Selamat Datang, Admin!</h3>
            <p class="text-orange-100">Selamat datang di sistem perpustakaan digital SMK</p>
        </div>
        <div class="p-3 bg-white bg-opacity-20 rounded-full">
            <i class="fas fa-chart-line text-3xl"></i>
        </div>
    </div>
</div>
@endsection
