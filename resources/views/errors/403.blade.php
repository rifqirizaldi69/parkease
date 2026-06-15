<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>403 - Akses Ditolak</title>
    @vite(['resources/css/app.css'])
</head>
<body class="bg-gray-50 h-screen flex items-center justify-center font-sans">
    <div class="text-center px-6">
        <h1 class="text-9xl font-black text-[#1e3a5f] opacity-20">403</h1>
        <h2 class="text-3xl font-bold text-gray-800 mt-4">Akses Terlarang</h2>
        <p class="text-gray-500 mt-2 mb-8">Maaf, peran Anda tidak memiliki izin untuk mengakses halaman ini.</p>
        <a href="{{ url('/') }}" class="bg-[#22c55e] hover:bg-green-600 text-white font-bold py-3 px-8 rounded-xl transition shadow-md">
            Kembali ke Beranda
        </a>
    </div>
</body>
</html>
