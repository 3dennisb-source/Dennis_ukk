@extends('layouts.siswa')

@section('title', 'Peminjaman')
@section('header_title', 'Peminjaman Buku')

@section('content')
<div class="bg-white rounded-lg shadow-md p-6">
    <div class="mb-6">
        <h2 class="text-2xl font-bold text-gray-800">Peminjaman Buku</h2>
        <p class="text-gray-600 mt-2">Pilih buku yang ingin Anda pinjam</p>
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

    <!-- Pinjam Modal -->
    <div id="pinjamModal" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50 hidden">
        <div class="relative top-20 mx-auto p-4 border w-96 shadow-lg rounded-md bg-white">
            <div class="flex justify-between items-center mb-4">
                <h3 class="text-lg font-semibold text-gray-900">Pinjam Buku</h3>
                <button onclick="closePinjamModal()" class="text-gray-400 hover:text-gray-600">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="mb-4">
                <p class="text-sm text-gray-600">Anda akan meminjam buku:</p>
                <p class="text-lg font-semibold text-gray-800" id="modalBookTitle"></p>
            </div>
            <form method="POST" action="{{ route('siswa.peminjaman.store') }}">
                @csrf
                <input type="hidden" name="buku_id" id="modalBookId">
                <div class="space-y-4">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Tanggal Pinjam</label>
                        <input type="date" name="tanggal_pinjam" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ date('Y-m-d') }}" readonly>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Tanggal Kembali</label>
                        <input type="date" name="tanggal_kembali" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" value="{{ date('Y-m-d', strtotime('+7 days')) }}" readonly>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Keterangan</label>
                        <textarea name="keterangan" rows="3" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" placeholder="Keterangan tambahan (opsional)"></textarea>
                    </div>
                </div>
                <div class="flex justify-end mt-6 space-x-3">
                    <button type="button" onclick="closePinjamModal()" class="bg-gray-200 text-gray-800 px-4 py-2 rounded-md hover:bg-gray-300 transition duration-200">
                        Batal
                    </button>
                    <button type="submit" class="bg-orange-600 text-white px-4 py-2 rounded-md hover:bg-orange-700 transition duration-200">
                        Pinjam Buku
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Filter -->
    <div class="bg-gray-50 rounded-lg p-4 mb-6">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Cari Buku</label>
                <input type="text" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" placeholder="Masukkan judul buku...">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Kategori</label>
                <select class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500">
                    <option value="">Semua Kategori</option>
                    @forelse($kategori as $kat)
                    <option value="{{ $kat->id }}">{{ $kat->nama_kategori }}</option>
                    @empty
                    @endforelse
                </select>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Urutkan</label>
                <select class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500">
                    <option value="judul">Judul</option>
                    <option value="pengarang">Pengarang</option>
                    <option value="tahun_terbit">Tahun Terbit</option>
                </select>
            </div>
        </div>
    </div>

    <!-- Book Grid -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
        @forelse($buku as $item)
        <div class="bg-white border border-gray-200 rounded-lg overflow-hidden hover:shadow-lg transition duration-200">
            <div class="h-48 bg-gray-200 flex items-center justify-center">
                @if($item->cover_buku)
                    <img src="{{ asset('uploads/covers/' . $item->cover_buku) }}" alt="{{ $item->judul }}" class="w-full h-full object-cover">
                @else
                    <i class="fas fa-book text-4xl text-gray-400"></i>
                @endif
            </div>
            <div class="p-4">
                <h3 class="text-lg font-semibold text-gray-800 mb-2">{{ $item->judul }}</h3>
                <p class="text-sm text-gray-600 mb-1">Pengarang: {{ $item->pengarang }}</p>
                <p class="text-sm text-gray-600 mb-1">Penerbit: {{ $item->penerbit }}</p>
                <p class="text-sm text-gray-600 mb-1">Tahun: {{ $item->tahun_terbit }}</p>
                <div class="flex justify-between items-center mt-4">
                    <span class="text-sm font-medium text-gray-700">
                        Tersedia: {{ $item->jumlah_tersedia }} / {{ $item->jumlah_buku }}
                    </span>
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full 
                        @if($item->status == 'tersedia') bg-green-100 text-green-800
                        @elseif($item->status == 'dipinjam') bg-yellow-100 text-yellow-800
                        @else bg-gray-100 text-gray-800 @endif">
                        {{ $item->status }}
                    </span>
                </div>
                <div class="mt-4">
                    <button onclick="pinjamBuku('{{ $item->id }}', '{{ $item->judul }}')" class="w-full bg-orange-600 text-white py-2 rounded-md hover:bg-orange-700 transition duration-200 @if($item->jumlah_tersedia == 0) opacity-50 cursor-not-allowed @endif" @if($item->jumlah_tersedia == 0) disabled @endif>
                        <i class="fas fa-book-reader mr-2"></i>
                        Pinjam Buku
                    </button>
                </div>
            </div>
        </div>
        @empty
        <div class="col-span-full text-center py-12">
            <i class="fas fa-book text-6xl text-gray-300 mb-4"></i>
            <p class="text-gray-500">Belum ada buku yang tersedia</p>
        </div>
        @endforelse
    </div>

    <!-- Pagination -->
    <div class="mt-8">
        {{ $buku->links() }}
    </div>
</div>

<script>
function pinjamBuku(bukuId, bookTitle) {
    document.getElementById('modalBookId').value = bukuId;
    document.getElementById('modalBookTitle').textContent = bookTitle;
    document.getElementById('pinjamModal').classList.remove('hidden');
}

function closePinjamModal() {
    document.getElementById('pinjamModal').classList.add('hidden');
}
</script>
@endsection
