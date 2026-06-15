<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>@yield('title') - Terminal Petugas</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- SweetAlert2 & HTML5 QR Code Scanner -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://unpkg.com/html5-qrcode"></script>
</head>
<body class="bg-gray-100 font-sans antialiased text-gray-900" x-data="{ sidebarOpen: false }">

    <div class="flex h-screen overflow-hidden">

        <!-- Sidebar -->
        <aside :class="sidebarOpen ? 'translate-x-0' : '-translate-x-full'" class="fixed inset-y-0 left-0 z-50 w-64 bg-[#1e3a5f] text-white transition-transform duration-300 ease-in-out md:relative md:translate-x-0 shadow-xl">
            <div class="flex items-center justify-center h-16 bg-[#152a45]">
                <span class="text-xl font-bold tracking-wider text-white"><i class="fas fa-shield-alt text-[#22c55e] mr-2"></i>Terminal <span class="text-[#22c55e]">Petugas</span></span>
            </div>
            <nav class="mt-6 px-4 space-y-2">
                <a href="{{ route('petugas.dashboard') }}" class="flex items-center px-4 py-3 {{ request()->routeIs('petugas.dashboard') ? 'bg-[#22c55e] text-white rounded-lg' : 'text-gray-300 hover:bg-[#152a45] hover:text-white rounded-lg transition' }}">
                    <i class="fas fa-desktop w-5 h-5 mr-3"></i> Monitor Area
                </a>
            </nav>
        </aside>

        <!-- Main Content -->
        <div class="flex-1 flex flex-col overflow-hidden">
            <header class="flex items-center justify-between h-16 px-6 bg-white border-b border-gray-200 shadow-sm">
                <button @click="sidebarOpen = !sidebarOpen" class="text-gray-500 focus:outline-none md:hidden">
                    <i class="fas fa-bars text-xl"></i>
                </button>
                <div class="flex items-center space-x-4 ml-auto">
                    <span class="font-medium text-gray-700"><i class="fas fa-user-circle text-[#22c55e] mr-1"></i> {{ Auth::user()->name }}</span>
                    <form method="POST" action="{{ route('logout') }}">
                        @csrf
                        <button type="submit" class="text-red-500 hover:text-red-700 font-semibold text-sm bg-red-50 px-3 py-1 rounded-md transition">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </button>
                    </form>
                </div>
            </header>

            <main class="flex-1 overflow-x-hidden overflow-y-auto bg-gray-100 p-4 md:p-6">
                @yield('content')
            </main>
        </div>
    </div>
</body>
</html>
