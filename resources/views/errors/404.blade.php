<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Tidak Ditemukan</title>
    @vite(['resources/css/app.css'])
</head>
<body class="bg-gray-50 h-screen flex items-center justify-center font-sans">
    <div class="text-center px-6">
        <h1 class="text-9xl font-black text-gray-300">404</h1>
        <h2 class="text-3xl font-bold text-gray-800 mt-4">Halaman Hilang</h2>
        <p class="text-gray-500 mt-2 mb-8">Slot parkir atau halaman yang Anda cari tidak ada di sistem kami.</p>
        <a href="{{ url('/') }}" class="bg-[#1e3a5f] hover:bg-[#152a45] text-white font-bold py-3 px-8 rounded-xl transition shadow-md">
            Kembali ke Rute Aman
        </a>
    </div>
</body>
</html>
