<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title') - ParkEase</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-50 font-sans antialiased text-gray-900 flex flex-col min-h-screen">

    {{-- =============================================
         NAVBAR
         - Responsif di semua breakpoint
         - Dropdown fixed z-index agar tidak tertutup
         - Alpine.js x-data di parent yang benar
    ============================================= --}}
    <nav class="bg-[#1e3a5f] text-white shadow-md sticky top-0 z-50">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between items-center h-16">

                {{-- Logo --}}
                <a href="{{ route('user.dashboard') }}"
                   class="text-xl sm:text-2xl font-bold tracking-wider hover:opacity-80 transition-opacity duration-200 flex-shrink-0">
                    Park<span class="text-[#22c55e]">Ease</span>
                </a>

                {{-- User Dropdown — x-data di sini agar scope benar --}}
                <div class="relative flex-shrink-0" x-data="{ open: false }">

                    {{-- Trigger Button --}}
                    <button
                        @click="open = !open"
                        @keydown.escape="open = false"
                        :aria-expanded="open"
                        aria-haspopup="true"
                        class="flex items-center gap-2 sm:gap-3 bg-[#152a45] hover:bg-[#1a3358] focus:ring-2 focus:ring-[#22c55e] focus:outline-none px-2.5 sm:px-3 py-1.5 rounded-full transition-all duration-200 border border-transparent hover:border-[#22c55e]/50"
                    >
                        {{-- Avatar --}}
                        @if(Auth::user()->profile_photo)
                            <img
                                src="{{ asset('storage/' . Auth::user()->profile_photo) }}"
                                alt="Foto profil {{ Auth::user()->name }}"
                                class="w-8 h-8 sm:w-9 sm:h-9 rounded-full object-cover border-2 border-[#22c55e] shadow-sm flex-shrink-0"
                                loading="lazy"
                            >
                        @else
                            <img
                                src="https://ui-avatars.com/api/?name={{ urlencode(Auth::user()->name) }}&background=22c55e&color=fff&bold=true&size=72"
                                alt="Avatar {{ Auth::user()->name }}"
                                class="w-8 h-8 sm:w-9 sm:h-9 rounded-full object-cover border-2 border-white/70 shadow-sm flex-shrink-0"
                                loading="lazy"
                            >
                        @endif

                        {{-- Name & Role — hidden di mobile kecil --}}
                        <div class="hidden sm:block text-left min-w-0">
                            <span class="block text-sm font-semibold leading-tight truncate max-w-[120px] lg:max-w-[180px]">
                                {{ Auth::user()->name }}
                            </span>
                            <span class="block text-xs text-blue-300 capitalize leading-tight">
                                {{ Auth::user()->role }}
                            </span>
                        </div>

                        {{-- Chevron --}}
                        <i class="fas fa-chevron-down text-xs text-gray-400 flex-shrink-0 transition-transform duration-200"
                           :class="open ? 'rotate-180' : ''"></i>
                    </button>

                    {{-- Dropdown Menu --}}
                    <div
                        x-show="open"
                        x-cloak
                        @click.outside="open = false"
                        @keydown.escape.window="open = false"
                        x-transition:enter="transition ease-out duration-150"
                        x-transition:enter-start="opacity-0 scale-95 -translate-y-1"
                        x-transition:enter-end="opacity-100 scale-100 translate-y-0"
                        x-transition:leave="transition ease-in duration-100"
                        x-transition:leave-start="opacity-100 scale-100 translate-y-0"
                        x-transition:leave-end="opacity-0 scale-95 -translate-y-1"
                        class="absolute right-0 top-full mt-2 w-52 sm:w-56 bg-white rounded-2xl shadow-xl border border-gray-100 py-1.5 origin-top-right"
                        role="menu"
                        aria-orientation="vertical"
                    >
                        {{-- User info header — tampil di semua ukuran --}}
                        <div class="px-4 py-3 border-b border-gray-100">
                            <p class="text-sm font-bold text-gray-900 truncate">{{ Auth::user()->name }}</p>
                            <p class="text-xs text-gray-500 truncate mt-0.5">{{ Auth::user()->email }}</p>
                        </div>

                        {{-- Menu Items --}}
                        <div class="py-1" role="none">
                            <a href="{{ route('profile.edit') }}"
                               class="flex items-center gap-3 px-4 py-2.5 text-sm text-gray-700 hover:bg-blue-50 hover:text-[#1e3a5f] transition-colors duration-150 font-medium"
                               role="menuitem">
                                <i class="fas fa-user-cog w-4 text-center text-gray-400 flex-shrink-0" aria-hidden="true"></i>
                                <span>Pengaturan Profil</span>
                            </a>

                            <a href="{{ route('user.booking.history') }}"
                               class="flex items-center gap-3 px-4 py-2.5 text-sm text-gray-700 hover:bg-blue-50 hover:text-[#1e3a5f] transition-colors duration-150 font-medium"
                               role="menuitem">
                                <i class="fas fa-history w-4 text-center text-gray-400 flex-shrink-0" aria-hidden="true"></i>
                                <span>Riwayat Transaksi</span>
                            </a>

                            <a href="{{ url('/') }}"
                               class="flex items-center gap-3 px-4 py-2.5 text-sm text-gray-700 hover:bg-blue-50 hover:text-[#1e3a5f] transition-colors duration-150 font-medium"
                               role="menuitem">
                                <i class="fas fa-globe w-4 text-center text-gray-400 flex-shrink-0" aria-hidden="true"></i>
                                <span>Halaman Depan</span>
                            </a>
                        </div>

                        <div class="border-t border-gray-100 my-0.5"></div>

                        {{-- Logout --}}
                        <div class="py-1" role="none">
                            <form method="POST" action="{{ route('logout') }}">
                                @csrf
                                <button
                                    type="submit"
                                    class="flex items-center gap-3 w-full px-4 py-2.5 text-sm text-red-600 hover:bg-red-50 transition-colors duration-150 font-semibold"
                                    role="menuitem"
                                >
                                    <i class="fas fa-sign-out-alt w-4 text-center flex-shrink-0" aria-hidden="true"></i>
                                    <span>Keluar</span>
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </nav>

    {{-- =============================================
         FLASH MESSAGES
         - Auto-dismiss via Alpine.js (3 detik)
         - Accessible ARIA live region
    ============================================= --}}
    @if(session('success') || session('error'))
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-5 w-full space-y-3">

            @if(session('success'))
                <div
                    x-data="{ show: true }"
                    x-show="show"
                    x-init="setTimeout(() => show = false, 5000)"
                    x-transition:leave="transition ease-in duration-300"
                    x-transition:leave-start="opacity-100 translate-y-0"
                    x-transition:leave-end="opacity-0 -translate-y-2"
                    class="bg-green-50 border-l-4 border-[#22c55e] text-green-800 p-4 rounded-r-xl shadow-sm flex items-start gap-3"
                    role="alert"
                    aria-live="polite"
                >
                    <i class="fas fa-check-circle text-[#22c55e] text-lg flex-shrink-0 mt-0.5" aria-hidden="true"></i>
                    <p class="font-medium text-sm sm:text-base flex-1">{{ session('success') }}</p>
                    <button @click="show = false" class="text-green-500 hover:text-green-700 transition-colors ml-auto flex-shrink-0" aria-label="Tutup notifikasi">
                        <i class="fas fa-times text-sm" aria-hidden="true"></i>
                    </button>
                </div>
            @endif

            @if(session('error'))
                <div
                    x-data="{ show: true }"
                    x-show="show"
                    x-init="setTimeout(() => show = false, 6000)"
                    x-transition:leave="transition ease-in duration-300"
                    x-transition:leave-start="opacity-100 translate-y-0"
                    x-transition:leave-end="opacity-0 -translate-y-2"
                    class="bg-red-50 border-l-4 border-red-500 text-red-800 p-4 rounded-r-xl shadow-sm flex items-start gap-3"
                    role="alert"
                    aria-live="assertive"
                >
                    <i class="fas fa-exclamation-circle text-red-500 text-lg flex-shrink-0 mt-0.5" aria-hidden="true"></i>
                    <p class="font-medium text-sm sm:text-base flex-1">{{ session('error') }}</p>
                    <button @click="show = false" class="text-red-400 hover:text-red-600 transition-colors ml-auto flex-shrink-0" aria-label="Tutup notifikasi">
                        <i class="fas fa-times text-sm" aria-hidden="true"></i>
                    </button>
                </div>
            @endif

        </div>
    @endif

    {{-- =============================================
         MAIN CONTENT
    ============================================= --}}
    <main class="flex-grow max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8 w-full">
        @yield('content')
    </main>

    {{-- =============================================
         FOOTER
    ============================================= --}}
    <footer class="bg-white border-t border-gray-200 mt-auto">
        <div class="max-w-7xl mx-auto py-5 px-4 sm:px-6 lg:px-8 flex flex-col sm:flex-row items-center justify-between gap-2 text-sm text-gray-500">
            <span>&copy; {{ date('Y') }} ParkEase System. All rights reserved.</span>
            <span class="text-xs text-gray-400">v1.0.0</span>
        </div>
    </footer>

    {{-- x-cloak style — paste ini ke app.css atau head jika belum ada --}}
    {{-- [x-cloak] { display: none !important; } --}}

</body>
</html>