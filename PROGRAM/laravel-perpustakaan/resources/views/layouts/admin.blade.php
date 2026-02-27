<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>@yield('title', 'Admin Dashboard') - Perpustakaan SMK</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-100">
    <div class="flex h-screen">
        <!-- Sidebar -->
        <div class="w-64 bg-orange-700 text-white">
            <div class="p-4">
                <div class="flex items-center space-x-3 mb-8">
                    <i class="fas fa-book-open text-2xl"></i>
                    <div>
                        <h1 class="text-xl font-bold">Perpustakaan SMK</h1>
                        <p class="text-xs text-orange-200">Panel Admin</p>
                    </div>
                </div>
                
                <nav class="space-y-2">
                    <a href="{{ route('admin.dashboard') }}" class="flex items-center space-x-3 p-3 rounded-lg hover:bg-orange-600 transition @if(request()->routeIs('admin.dashboard')) bg-orange-600 @endif">
                        <i class="fas fa-tachometer-alt"></i>
                        <span>Dashboard</span>
                    </a>
                    <a href="{{ route('admin.buku') }}" class="flex items-center space-x-3 p-3 rounded-lg hover:bg-orange-600 transition @if(request()->routeIs('admin.buku')) bg-orange-600 @endif">
                        <i class="fas fa-book"></i>
                        <span>Kelola Buku</span>
                    </a>
                    <a href="{{ route('admin.anggota') }}" class="flex items-center space-x-3 p-3 rounded-lg hover:bg-orange-600 transition @if(request()->routeIs('admin.anggota')) bg-orange-600 @endif">
                        <i class="fas fa-users"></i>
                        <span>Kelola Anggota</span>
                    </a>
                    <a href="{{ route('admin.laporan') }}" class="flex items-center space-x-3 p-3 rounded-lg hover:bg-orange-600 transition @if(request()->routeIs('admin.laporan')) bg-orange-600 @endif">
                        <i class="fas fa-chart-bar"></i>
                        <span>Laporan</span>
                    </a>
                    <a href="{{ route('admin.pengaturan') }}" class="flex items-center space-x-3 p-3 rounded-lg hover:bg-orange-600 transition @if(request()->routeIs('admin.pengaturan')) bg-orange-600 @endif">
                        <i class="fas fa-cog"></i>
                        <span>Pengaturan</span>
                    </a>
                </nav>
            </div>
            
            <div class="absolute bottom-0 w-64 p-4 border-t border-orange-600">
                <div class="flex items-center space-x-3">
                    <div class="w-10 h-10 bg-orange-600 rounded-full flex items-center justify-center">
                        <i class="fas fa-user"></i>
                    </div>
                    <div>
                        <p class="text-sm font-semibold">{{ session('nama_lengkap') }}</p>
                        <p class="text-xs text-orange-200">Administrator</p>
                    </div>
                </div>
                <form method="POST" action="{{ route('logout') }}" class="mt-3">
                    @csrf
                    <button type="submit" class="flex items-center space-x-2 text-sm text-orange-200 hover:text-white w-full text-left">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Logout</span>
                    </button>
                </form>
            </div>
        </div>
        
        <!-- Main Content -->
        <div class="flex-1 overflow-auto">
            <!-- Header -->
            <header class="bg-white shadow-sm border-b">
                <div class="px-6 py-4">
                    <div class="flex items-center justify-between">
                        <h1 class="text-2xl font-bold text-gray-800">
                            @yield('header_title', 'Dashboard')
                        </h1>
                        <form method="POST" action="{{ route('logout') }}" class="flex items-center space-x-4">
                            @csrf
                            <span class="text-gray-600">
                                <i class="fas fa-user mr-2"></i>
                                {{ session('nama_lengkap') }}
                            </span>
                            <button type="submit" class="text-red-600 hover:text-red-800">
                                <i class="fas fa-sign-out-alt"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </header>
            
            <!-- Content -->
            <main class="p-6">
                @yield('content')
            </main>
        </div>
    </div>
</body>
</html>
