<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title') - ParkEase Admin</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <!-- Font Awesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Chart.js CDN -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body class="bg-gray-100 font-sans antialiased text-gray-900" x-data="{ sidebarOpen: false }">

    <div class="flex h-screen overflow-hidden">
        <div x-show="sidebarOpen" @click="sidebarOpen = false" x-transition.opacity class="fixed inset-0 z-40 bg-black bg-opacity-50 md:hidden"></div>

        <!-- Sidebar (Dark Navy) -->
        <aside :class="sidebarOpen ? 'translate-x-0' : '-translate-x-full'" class="fixed inset-y-0 left-0 z-50 w-64 bg-[#1e3a5f] text-white transition-transform duration-300 ease-in-out md:relative md:translate-x-0">
            <div class="flex items-center justify-center h-16 bg-[#152a45] shadow-md">
                <span class="text-2xl font-bold tracking-wider text-white">Park<span class="text-[#22c55e]">Ease</span></span>
            </div>
            <nav class="mt-6 px-4 space-y-2">
                <a href="{{ route('admin.dashboard') }}" class="flex items-center px-4 py-3 {{ request()->routeIs('admin.dashboard') ? 'bg-[#22c55e] text-white rounded-lg' : 'text-gray-300 hover:bg-[#152a45] hover:text-white rounded-lg transition' }}">
                    <i class="fas fa-home w-5 h-5 mr-3"></i> Dashboard
                </a>
                <a href="{{ route('admin.areas.index') }}" class="flex items-center px-4 py-3 {{ request()->routeIs('admin.areas.*') ? 'bg-[#22c55e] text-white rounded-lg' : 'text-gray-300 hover:bg-[#152a45] hover:text-white rounded-lg transition' }}">
                    <i class="fas fa-map-marker-alt w-5 h-5 mr-3"></i> Area Parkir
                </a>
                <!-- Link Slot Parkir Baru -->
                <a href="{{ route('admin.slots.index') }}" class="flex items-center px-4 py-3 {{ request()->routeIs('admin.slots.*') ? 'bg-[#22c55e] text-white rounded-lg' : 'text-gray-300 hover:bg-[#152a45] hover:text-white rounded-lg transition' }}">
                    <i class="fas fa-car w-5 h-5 mr-3"></i> Slot Parkir
                </a>
                <!-- Link Manajemen User Baru -->
                <a href="{{ route('admin.users.index') }}" class="flex items-center px-4 py-3 {{ request()->routeIs('admin.users.*') ? 'bg-[#22c55e] text-white rounded-lg' : 'text-gray-300 hover:bg-[#152a45] hover:text-white rounded-lg transition' }}">
                    <i class="fas fa-users w-5 h-5 mr-3"></i> Manajemen User
                </a>
                <a href="{{ route('admin.logs.index') }}" class="flex items-center px-4 py-3 {{ request()->routeIs('admin.logs.*') ? 'bg-[#22c55e] text-white rounded-lg' : 'text-gray-300 hover:bg-[#152a45] hover:text-white rounded-lg transition' }}">
                    <i class="fas fa-clipboard-list w-5 h-5 mr-3"></i> Log Aktivitas
                </a>
            </nav>
        </aside>

        <!-- Main Content -->
        <div class="flex-1 flex flex-col overflow-hidden">
            <!-- Topbar -->
            <header class="flex items-center justify-between h-16 px-6 bg-white border-b border-gray-200">
                <button @click="sidebarOpen = !sidebarOpen" class="text-gray-500 focus:outline-none md:hidden">
                    <i class="fas fa-bars text-xl"></i>
                </button>
                <div class="flex items-center space-x-4 ml-auto">
                    <span class="font-medium text-gray-700">Halo, {{ Auth::user()->name }}</span>
                    <form method="POST" action="{{ route('logout') }}">
                        @csrf
                        <button type="submit" class="text-red-500 hover:text-red-700 font-semibold text-sm">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </button>
                    </form>
                </div>
            </header>

            <!-- Page Content -->
            <main class="flex-1 overflow-x-hidden overflow-y-auto bg-gray-100 p-6">
                @if(session('success'))
                    <div class="mb-4 bg-green-100 border-l-4 border-[#22c55e] text-green-700 p-4 rounded shadow-sm" role="alert">
                        <p>{{ session('success') }}</p>
                    </div>
                @endif
                @yield('content')
            </main>
        </div>
    </div>
</body>
</html>
