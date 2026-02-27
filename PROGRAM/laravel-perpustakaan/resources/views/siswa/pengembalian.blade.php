@extends('layouts.siswa')

@section('title', 'Pengembalian')
@section('header_title', 'Pengembalian Buku')

@section('content')
<div class="bg-white rounded-lg shadow-md p-6">
    <div class="mb-6">
        <h2 class="text-2xl font-bold text-gray-800">Pengembalian Buku</h2>
        <p class="text-gray-600 mt-2">Daftar buku yang sedang Anda pinjam</p>
    </div>

    <!-- Active Loans -->
    <div class="space-y-4">
        @forelse($peminjaman_aktif as $item)
        <div class="bg-white border border-gray-200 rounded-lg p-6 hover:shadow-md transition duration-200">
            <div class="flex justify-between items-start">
                <div class="flex-1">
                    <div class="flex items-center mb-4">
                        <div class="w-12 h-12 bg-orange-100 rounded-full flex items-center justify-center mr-4">
                            <i class="fas fa-book text-orange-600"></i>
                        </div>
                        <div>
                            <h3 class="text-lg font-semibold text-gray-800">{{ $item->judul }}</h3>
                            <p class="text-sm text-gray-600">Kode: {{ $item->kode_buku }}</p>
                        </div>
                    </div>
                    
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
                        <div>
                            <p class="text-sm text-gray-600">Tanggal Pinjam</p>
                            <p class="text-sm font-medium text-gray-800">{{ $item->tanggal_pinjam }}</p>
                        </div>
                        <div>
                            <p class="text-sm text-gray-600">Batas Pengembalian</p>
                            <p class="text-sm font-medium text-gray-800">{{ $item->tanggal_kembali }}</p>
                        </div>
                    </div>

                    <div class="flex justify-between items-center">
                        <div>
                            @if($item->status == 'terlambat')
                            <div class="text-red-600">
                                <i class="fas fa-exclamation-triangle mr-2"></i>
                                <span class="text-sm font-medium">Terlambat!</span>
                            </div>
                            @endif
                        </div>
                        <form method="POST" action="{{ route('siswa.kembalikan.buku', $item->id) }}" onsubmit="return confirm('Apakah Anda yakin ingin mengembalikan buku ini?')">
                            @csrf
                            <button type="submit" class="bg-green-600 text-white px-4 py-2 rounded-md hover:bg-green-700 transition duration-200">
                                <i class="fas fa-undo mr-2"></i>
                                Kembalikan Buku
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        @empty
        <div class="text-center py-12">
            <i class="fas fa-inbox text-6xl text-gray-300 mb-4"></i>
            <p class="text-gray-500">Anda tidak memiliki buku yang sedang dipinjam</p>
            <a href="{{ route('siswa.peminjaman') }}" class="mt-4 inline-block bg-orange-600 text-white px-4 py-2 rounded-md hover:bg-orange-700 transition duration-200">
                <i class="fas fa-book-reader mr-2"></i>
                Pinjam Buku
            </a>
        </div>
        @endforelse
    </div>
</div>
@endsection
