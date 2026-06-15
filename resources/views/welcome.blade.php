<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ParkEase - Sistem Parkir Cerdas</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/alpinejs@3.x.x/dist/cdn.min.js"></script>
</head>
<body class="bg-gray-50 font-sans antialiased text-gray-900 overflow-x-hidden">

    <nav class="absolute top-0 left-0 w-full z-50 bg-transparent">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between items-center h-20">

                <div class="flex items-center gap-3">
                    <img src="{{ asset('images/logo.png') }}" alt="Logo ParkEase" class="h-20 w-auto object-contain fallback-logo" onerror="this.style.display='none'; document.getElementById('text-logo').style.display='block';">

                    <span id="text-logo" class="text-3xl font-black tracking-wider text-[#1e3a5f] hidden sm:block" style="display: none;">
                        Park<span class="text-[#22c55e]">Ease</span>
                    </span>
                </div>

                <div class="flex items-center space-x-4">
                    @if (Route::has('login'))
                        @auth
                            @if(Auth::user()->role === 'admin')
                                <a href="{{ route('admin.dashboard') }}" class="font-bold text-[#1e3a5f] hover:text-[#22c55e] transition">Dashboard Admin</a>
                            @elseif(Auth::user()->role === 'petugas')
                                <a href="{{ route('petugas.dashboard') }}" class="font-bold text-[#1e3a5f] hover:text-[#22c55e] transition">Terminal Petugas</a>
                            @else
                                <a href="{{ route('user.dashboard') }}" class="font-bold text-[#1e3a5f] hover:text-[#22c55e] transition">Dashboard Saya</a>
                            @endif
                        @else
                            <a href="{{ route('login') }}" class="font-bold text-[#1e3a5f] hover:text-gray-600 transition bg-white px-5 py-2 rounded-full shadow-sm border border-gray-100">Masuk</a>
                            @if (Route::has('register'))
                                <a href="{{ route('register') }}" class="bg-[#22c55e] hover:bg-green-600 text-white font-bold py-2 px-6 rounded-full shadow-lg transition transform hover:-translate-y-0.5">Daftar Sekarang</a>
                            @endif
                        @endauth
                    @endif
                </div>
            </div>
        </div>
    </nav>

    <div class="relative bg-white overflow-hidden min-h-screen flex items-center">
        <div class="absolute inset-y-0 right-0 w-1/2 bg-[#1e3a5f] rounded-l-[100px] hidden lg:block transform translate-x-1/3"></div>

        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-10 w-full pt-20">
            <div class="lg:w-1/2 pr-8">
                <div class="inline-flex items-center px-4 py-2 rounded-full bg-blue-50 text-blue-700 font-semibold text-sm mb-6 border border-blue-100 shadow-sm">
                    <i class="fas fa-bolt text-yellow-500 mr-2"></i> Solusi Parkir Tanpa Antre di Purwokerto
                </div>
                <h1 class="text-5xl md:text-6xl font-black text-[#1e3a5f] leading-tight mb-6 drop-shadow-sm">
                    Booking Slot Parkir <br>
                    <span class="text-[#22c55e]">Lebih Cepat & Mudah</span>
                </h1>
                <p class="text-lg text-gray-500 mb-8 leading-relaxed">
                    Tinggalkan cara lama mencari tempat parkir. Dengan ParkEase, amankan slot kendaraan Anda di area kampus dan pusat perbelanjaan secara real-time hanya dari genggaman.
                </p>

                <div class="flex flex-col sm:flex-row gap-4">
                    @auth
                        <a href="{{ Auth::user()->role === 'admin' ? route('admin.dashboard') : (Auth::user()->role === 'petugas' ? route('petugas.dashboard') : route('user.dashboard')) }}" class="bg-[#1e3a5f] hover:bg-[#152a45] text-white font-bold text-center py-4 px-8 rounded-xl shadow-xl transition transform hover:-translate-y-1 flex items-center justify-center">
                            Lanjutkan ke Dashboard <i class="fas fa-arrow-right ml-2"></i>
                        </a>
                    @else
                        <a href="{{ route('register') }}" class="bg-[#1e3a5f] hover:bg-[#152a45] text-white font-bold text-center py-4 px-8 rounded-xl shadow-xl transition transform hover:-translate-y-1">
                            Mulai Gunakan Gratis
                        </a>
                        <a href="#fitur" class="bg-white hover:bg-gray-50 text-[#1e3a5f] font-bold text-center py-4 px-8 rounded-xl shadow-md border border-gray-200 transition">
                            Pelajari Fitur
                        </a>
                    @endauth
                </div>
            </div>
        </div>
    </div>

    <div id="fitur" class="py-20 bg-gray-50 relative">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="text-center mb-16">
                <h2 class="text-3xl font-black text-[#1e3a5f]">Mengapa Menggunakan ParkEase?</h2>
                <p class="text-gray-500 mt-4">Fasilitas unggulan untuk kenyamanan mobilitas Anda.</p>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-3 gap-10">
                <div class="bg-white p-8 rounded-3xl shadow-sm border border-gray-100 hover:shadow-lg transition duration-300 transform hover:-translate-y-2">
                    <div class="w-14 h-14 bg-green-100 text-[#22c55e] rounded-2xl flex items-center justify-center text-2xl mb-6">
                        <i class="fas fa-qrcode"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-900 mb-3">Tiket QR Cerdas</h3>
                    <p class="text-gray-500 leading-relaxed">
                        Tidak perlu karcis kertas yang gampang hilang. Pakai QR Code dari HP untuk check-in dan check-out otomatis di gerbang.
                    </p>
                </div>

                <div class="bg-white p-8 rounded-3xl shadow-sm border border-gray-100 hover:shadow-lg transition duration-300 transform md:-translate-y-4 hover:-translate-y-6">
                    <div class="w-14 h-14 bg-blue-100 text-[#1e3a5f] rounded-2xl flex items-center justify-center text-2xl mb-6">
                        <i class="fas fa-satellite-dish"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-900 mb-3">Monitor Real-time</h3>
                    <p class="text-gray-500 leading-relaxed">
                        Cek ketersediaan slot kosong langsung dari web. Bebas drama muter-muter nyari parkiran penuh.
                    </p>
                </div>

                <div class="bg-white p-8 rounded-3xl shadow-sm border border-gray-100 hover:shadow-lg transition duration-300 transform hover:-translate-y-2">
                    <div class="w-14 h-14 bg-yellow-100 text-yellow-600 rounded-2xl flex items-center justify-center text-2xl mb-6">
                        <i class="fas fa-wallet"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-900 mb-3">Kalkulasi Transparan</h3>
                    <p class="text-gray-500 leading-relaxed">
                        Tahu estimasi biaya sejak awal booking. Tagihan akhir dihitung akurat berdasarkan jam riil kamu terparkir di lokasi.
                    </p>
                </div>
            </div>
        </div>
    </div>

    <div class="py-20 bg-white" id="faq">
        <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="text-center mb-16">
                <h2 class="text-3xl font-black text-[#1e3a5f]">Pertanyaan yang Sering Diajukan (FAQ)</h2>
                <p class="text-gray-500 mt-4">Masih bingung cara pakainya? Cek jawabannya di sini.</p>
            </div>

            <div class="space-y-4" x-data="{ activeAccordion: null }">

                <div class="border border-gray-200 rounded-2xl overflow-hidden transition-all duration-200" :class="activeAccordion === 1 ? 'bg-blue-50/50 shadow-md ring-1 ring-[#1e3a5f]/20' : 'bg-white hover:bg-gray-50'">
                    <button @click="activeAccordion = activeAccordion === 1 ? null : 1" class="w-full flex justify-between items-center p-6 text-left focus:outline-none">
                        <span class="font-bold text-[#1e3a5f] text-lg pr-4">Gimana sih cara check-in kalau sudah booking?</span>
                        <div class="flex-shrink-0 w-8 h-8 rounded-full bg-gray-100 flex items-center justify-center text-gray-500 transition-transform duration-300" :class="activeAccordion === 1 ? 'rotate-180 bg-[#1e3a5f] text-white' : ''">
                            <i class="fas fa-chevron-down"></i>
                        </div>
                    </button>
                    <div x-show="activeAccordion === 1" x-transition:enter="transition ease-out duration-200" x-transition:enter-start="opacity-0 -translate-y-2" x-transition:enter-end="opacity-100 translate-y-0" style="display: none;">
                        <div class="p-6 pt-0 text-gray-600 leading-relaxed border-t border-gray-100">
                            Gampang banget. Begitu selesai booking, kamu bakal dapat tiket QR Code. Pas sampai di lokasi parkir, tinggal tunjukin QR Code itu ke petugas buat di-scan. Otomatis status parkirmu berubah jadi 'Terisi'.
                        </div>
                    </div>
                </div>

                <div class="border border-gray-200 rounded-2xl overflow-hidden transition-all duration-200" :class="activeAccordion === 2 ? 'bg-blue-50/50 shadow-md ring-1 ring-[#1e3a5f]/20' : 'bg-white hover:bg-gray-50'">
                    <button @click="activeAccordion = activeAccordion === 2 ? null : 2" class="w-full flex justify-between items-center p-6 text-left focus:outline-none">
                        <span class="font-bold text-[#1e3a5f] text-lg pr-4">Bisa nggak membatalkan reservasi yang udah dibuat?</span>
                        <div class="flex-shrink-0 w-8 h-8 rounded-full bg-gray-100 flex items-center justify-center text-gray-500 transition-transform duration-300" :class="activeAccordion === 2 ? 'rotate-180 bg-[#1e3a5f] text-white' : ''">
                            <i class="fas fa-chevron-down"></i>
                        </div>
                    </button>
                    <div x-show="activeAccordion === 2" x-transition:enter="transition ease-out duration-200" x-transition:enter-start="opacity-0 -translate-y-2" x-transition:enter-end="opacity-100 translate-y-0" style="display: none;">
                        <div class="p-6 pt-0 text-gray-600 leading-relaxed border-t border-gray-100">
                            Bisa! Kamu bisa ngebatalin booking langsung dari halaman riwayat di dashboard. Tapi ingat ya, pembatalan cuma bisa dilakukan kalau kamu *belum* check-in di gerbang parkir.
                        </div>
                    </div>
                </div>

                <div class="border border-gray-200 rounded-2xl overflow-hidden transition-all duration-200" :class="activeAccordion === 3 ? 'bg-blue-50/50 shadow-md ring-1 ring-[#1e3a5f]/20' : 'bg-white hover:bg-gray-50'">
                    <button @click="activeAccordion = activeAccordion === 3 ? null : 3" class="w-full flex justify-between items-center p-6 text-left focus:outline-none">
                        <span class="font-bold text-[#1e3a5f] text-lg pr-4">Nanti kalau parkirnya lebih lama dari estimasi, kena denda nggak?</span>
                        <div class="flex-shrink-0 w-8 h-8 rounded-full bg-gray-100 flex items-center justify-center text-gray-500 transition-transform duration-300" :class="activeAccordion === 3 ? 'rotate-180 bg-[#1e3a5f] text-white' : ''">
                            <i class="fas fa-chevron-down"></i>
                        </div>
                    </button>
                    <div x-show="activeAccordion === 3" x-transition:enter="transition ease-out duration-200" x-transition:enter-start="opacity-0 -translate-y-2" x-transition:enter-end="opacity-100 translate-y-0" style="display: none;">
                        <div class="p-6 pt-0 text-gray-600 leading-relaxed border-t border-gray-100">
                            Nggak ada denda. Durasi yang kamu masukin di awal itu cuma buat hitung estimasi bayar. Nanti biaya aslinya bakal dihitung otomatis dari selisih waktu antara kamu scan masuk sampai scan keluar. Bayar sesuai jam parkir aslimu aja.
                        </div>
                    </div>
                </div>

                <div class="border border-gray-200 rounded-2xl overflow-hidden transition-all duration-200" :class="activeAccordion === 4 ? 'bg-blue-50/50 shadow-md ring-1 ring-[#1e3a5f]/20' : 'bg-white hover:bg-gray-50'">
                    <button @click="activeAccordion = activeAccordion === 4 ? null : 4" class="w-full flex justify-between items-center p-6 text-left focus:outline-none">
                        <span class="font-bold text-[#1e3a5f] text-lg pr-4">Slot parkir saya bakal aman dari serobotan orang lain kan?</span>
                        <div class="flex-shrink-0 w-8 h-8 rounded-full bg-gray-100 flex items-center justify-center text-gray-500 transition-transform duration-300" :class="activeAccordion === 4 ? 'rotate-180 bg-[#1e3a5f] text-white' : ''">
                            <i class="fas fa-chevron-down"></i>
                        </div>
                    </button>
                    <div x-show="activeAccordion === 4" x-transition:enter="transition ease-out duration-200" x-transition:enter-start="opacity-0 -translate-y-2" x-transition:enter-end="opacity-100 translate-y-0" style="display: none;">
                        <div class="p-6 pt-0 text-gray-600 leading-relaxed border-t border-gray-100">
                            Pasti aman. Begitu kamu booking, slot itu di monitor petugas warnanya langsung berubah jadi kuning (di-booking). Jadi petugas bakal mastiin cuma kendaraan dengan plat nomor yang sesuai tiketmu yang boleh ngisi tempat itu.
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <footer class="bg-[#1e3a5f] text-white py-12 border-t border-[#152a45]">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col md:flex-row justify-between items-center">
            <div class="mb-6 md:mb-0 text-center md:text-left">
                <span class="text-2xl font-black tracking-wider">
                    Park<span class="text-[#22c55e]">Ease</span>
                </span>
                <p class="text-blue-200 text-sm mt-2">Sistem Manajemen Parkir Cerdas &copy; {{ date('Y') }}</p>
            </div>
            <div class="flex space-x-6 text-blue-200">
                <a href="https://www.instagram.com/rifqirizaldi0/" class="hover:text-white transition hover:-translate-y-1 transform inline-block"><i class="fab fa-instagram text-xl"></i></a>
                {{-- <a href="#" class="hover:text-white transition hover:-translate-y-1 transform inline-block"><i class="fab fa-github text-xl"></i></a> --}}
                {{-- <a href="#" class="hover:text-white transition hover:-translate-y-1 transform inline-block"><i class="fab fa-twitter text-xl"></i></a> --}}
            </div>
        </div>
    </footer>

</body>
</html>
