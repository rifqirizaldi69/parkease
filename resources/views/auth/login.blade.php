<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Masuk - ParkEase</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-[#1e3a5f] font-sans antialiased text-gray-900 flex items-center justify-center min-h-screen relative overflow-hidden">

    <!-- Dekorasi Background -->
    <div class="absolute top-0 left-0 w-full h-full overflow-hidden z-0 opacity-10 pointer-events-none">
        <div class="absolute -top-24 -left-24 w-96 h-96 bg-white rounded-full mix-blend-overlay filter blur-3xl opacity-50"></div>
        <div class="absolute bottom-0 right-0 w-full h-1/2 bg-gradient-to-t from-[#22c55e] to-transparent mix-blend-overlay"></div>
    </div>

    <div class="w-full max-w-md p-6 relative z-10">
        <!-- Card Form -->
        <div class="bg-white rounded-3xl shadow-2xl p-8 sm:p-10 border border-gray-100">
            <div class="text-center mb-8">
                <a href="{{ url('/') }}" class="text-3xl font-black tracking-wider text-[#1e3a5f] inline-block transition transform hover:scale-105">
                    Park<span class="text-[#22c55e]">Ease</span>
                </a>
                <p class="text-sm text-gray-500 mt-2">Selamat datang kembali! Silakan masuk.</p>
            </div>

            <!-- Session Status -->
            <x-auth-session-status class="mb-4 text-sm font-medium text-green-600 bg-green-50 p-3 rounded-lg" :status="session('status')" />

            <form method="POST" action="{{ route('login') }}" class="space-y-5">
                @csrf

                <!-- Email Address -->
                <div>
                    <label for="email" class="block text-sm font-semibold text-gray-700 mb-1">Email</label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class="fas fa-envelope text-gray-400"></i>
                        </div>
                        <input id="email" class="block w-full pl-10 pr-3 py-3 border border-gray-300 rounded-xl focus:ring-[#22c55e] focus:border-[#22c55e] sm:text-sm transition shadow-sm" type="email" name="email" :value="old('email')" required autofocus autocomplete="username" placeholder="nama@email.com">
                    </div>
                    <x-input-error :messages="$errors->get('email')" class="mt-2 text-xs text-red-500" />
                </div>

                <!-- Password -->
                <div>
                    <div class="flex justify-between items-center mb-1">
                        <label for="password" class="block text-sm font-semibold text-gray-700">Password</label>
                        @if (Route::has('password.request'))
                            <a class="text-xs font-medium text-[#22c55e] hover:text-green-700 transition" href="{{ route('password.request') }}">
                                Lupa password?
                            </a>
                        @endif
                    </div>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class="fas fa-lock text-gray-400"></i>
                        </div>
                        <input id="password" class="block w-full pl-10 pr-3 py-3 border border-gray-300 rounded-xl focus:ring-[#22c55e] focus:border-[#22c55e] sm:text-sm transition shadow-sm" type="password" name="password" required autocomplete="current-password" placeholder="••••••••">
                    </div>
                    <x-input-error :messages="$errors->get('password')" class="mt-2 text-xs text-red-500" />
                </div>

                <!-- Remember Me -->
                <div class="flex items-center">
                    <input id="remember_me" type="checkbox" class="w-4 h-4 rounded border-gray-300 text-[#22c55e] focus:ring-[#22c55e] transition" name="remember">
                    <label for="remember_me" class="ml-2 block text-sm text-gray-600 cursor-pointer">
                        Ingat Saya
                    </label>
                </div>

                <!-- Action Button -->
                <div class="pt-2">
                    <button type="submit" class="w-full flex justify-center py-3 px-4 border border-transparent rounded-xl shadow-md text-sm font-bold text-white bg-[#1e3a5f] hover:bg-[#152a45] focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-[#1e3a5f] transition duration-200 transform hover:-translate-y-0.5">
                        <i class="fas fa-sign-in-alt mr-2 mt-0.5"></i> Masuk Sekarang
                    </button>
                </div>
            </form>

            <div class="mt-6 text-center">
                <p class="text-sm text-gray-600">
                    Belum punya akun?
                    <a href="{{ route('register') }}" class="font-bold text-[#22c55e] hover:text-green-700 transition">Daftar di sini</a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>
