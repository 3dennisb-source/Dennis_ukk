@extends('layouts.admin')

@section('title', 'Edit Buku')
@section('header_title', 'Edit Buku')

@section('content')
<div class="bg-white rounded-lg shadow-md p-6">
    <div class="mb-6">
        <h2 class="text-2xl font-bold text-gray-800">Edit Buku</h2>
        <p class="text-gray-600 mt-2">Perbarui informasi buku</p>
    </div>

    @if(session('success'))
        <div class="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded-lg mb-6">
            <div class="flex items-center">
                <i class="fas fa-check-circle mr-2"></i>
                {{ session('success') }}
            </div>
        </div>
    @endif

    @if(session('error'))
        <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg mb-6">
            <div class="flex items-center">
                <i class="fas fa-exclamation-circle mr-2"></i>
                {{ session('error') }}
            </div>
        </div>
    @endif

    <form method="POST" action="{{ route('admin.buku.update', $buku->id) }}">
        @csrf
        @method('PUT')
        <div class="space-y-4">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Kode Buku</label>
                <input type="text" name="kode_buku" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ $buku->kode_buku }}">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Judul</label>
                <input type="text" name="judul" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ $buku->judul }}">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Pengarang</label>
                <input type="text" name="pengarang" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ $buku->pengarang }}">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Penerbit</label>
                <input type="text" name="penerbit" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ $buku->penerbit }}">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Tahun Terbit</label>
                <input type="number" name="tahun_terbit" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ $buku->tahun_terbit }}">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">ISBN</label>
                <input type="text" name="isbn" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ $buku->isbn }}">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Kategori</label>
                <select name="kategori_id" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500">
                    <option value="">Pilih Kategori</option>
                    @forelse($kategori as $kat)
                    <option value="{{ $kat->id }}" @if($buku->kategori_id == $kat->id) selected @endif>{{ $kat->nama_kategori }}</option>
                    @empty
                    @endforelse
                </select>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Jumlah Buku</label>
                <input type="number" name="jumlah_buku" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ $buku->jumlah_buku }}">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Rak</label>
                <input type="text" name="rak" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ $buku->rak }}">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Deskripsi</label>
                <textarea name="deskripsi" rows="3" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500">{{ $buku->deskripsi }}</textarea>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Status</label>
                <select name="status" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500">
                    <option value="tersedia" @if($buku->status == 'tersedia') selected @endif>Tersedia</option>
                    <option value="dipinjam" @if($buku->status == 'dipinjam') selected @endif>Dipinjam</option>
                    <option value="rusak" @if($buku->status == 'rusak') selected @endif>Rusak</option>
                    <option value="hilang" @if($buku->status == 'hilang') selected @endif>Hilang</option>
                </select>
            </div>
        </div>
        <div class="flex justify-end mt-6 space-x-3">
            <a href="{{ route('admin.buku') }}" class="bg-gray-200 text-gray-800 px-4 py-2 rounded-md hover:bg-gray-300 transition duration-200">
                <i class="fas fa-arrow-left mr-2"></i>
                Kembali
            </a>
            <button type="submit" class="bg-orange-600 text-white px-4 py-2 rounded-md hover:bg-orange-700 transition duration-200">
                <i class="fas fa-save mr-2"></i>
                Perbarui
            </button>
        </div>
    </form>
</div>
@endsection
