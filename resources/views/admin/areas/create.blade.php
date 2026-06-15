@extends('layouts.admin')

@section('title', 'Tambah Area Parkir')

@section('content')
<div class="mb-6 flex justify-between items-center">
    <div>
        <h1 class="text-2xl font-bold text-[#1e3a5f]">Tambah Area Parkir</h1>
        <p class="text-gray-500 text-sm">Tambahkan lokasi parkir baru ke dalam sistem.</p>
    </div>
    <a href="{{ route('admin.areas.index') }}" class="text-gray-500 hover:text-gray-700 transition">
        <i class="fas fa-arrow-left mr-1"></i> Kembali
    </a>
</div>

<div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
    <form action="{{ route('admin.areas.store') }}" method="POST" enctype="multipart/form-data">
        @csrf

        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
            <!-- Nama Area -->
            <div>
                <label for="name" class="block text-sm font-medium text-gray-700 mb-1">Nama Area *</label>
                <input type="text" id="name" name="name" value="{{ old('name') }}" required class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                @error('name') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
            </div>

            <!-- Lokasi -->
            <div>
                <label for="location" class="block text-sm font-medium text-gray-700 mb-1">Lokasi Singkat *</label>
                <input type="text" id="location" name="location" value="{{ old('location') }}" placeholder="Misal: Purwokerto Barat" required class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                @error('location') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
            </div>

            <!-- Total Slot -->
            <div>
                <label for="total_slots" class="block text-sm font-medium text-gray-700 mb-1">Total Kapasitas Slot *</label>
                <input type="number" id="total_slots" name="total_slots" value="{{ old('total_slots') }}" required min="1" class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                @error('total_slots') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
            </div>

            <!-- Foto Area -->
            <div>
                <label for="image" class="block text-sm font-medium text-gray-700 mb-1">Foto Area (Opsional)</label>
                <input type="file" id="image" name="image" accept="image/*" class="w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-md file:border-0 file:text-sm file:font-semibold file:bg-blue-50 file:text-blue-700 hover:file:bg-blue-100">
                @error('image') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
            </div>

            <!-- Tarif Mobil -->
            <div>
                <label for="price_per_hour_mobil" class="block text-sm font-medium text-gray-700 mb-1">Tarif Mobil (Rp/Jam) *</label>
                <input type="number" id="price_per_hour_mobil" name="price_per_hour_mobil" value="{{ old('price_per_hour_mobil', 5000) }}" required min="0" class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                @error('price_per_hour_mobil') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
            </div>

            <!-- Tarif Motor -->
            <div>
                <label for="price_per_hour_motor" class="block text-sm font-medium text-gray-700 mb-1">Tarif Motor (Rp/Jam) *</label>
                <input type="number" id="price_per_hour_motor" name="price_per_hour_motor" value="{{ old('price_per_hour_motor', 3000) }}" required min="0" class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                @error('price_per_hour_motor') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
            </div>
        </div>

        <!-- Alamat Lengkap -->
        <div class="mb-6">
            <label for="address" class="block text-sm font-medium text-gray-700 mb-1">Alamat Lengkap *</label>
            <textarea id="address" name="address" rows="3" required class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">{{ old('address') }}</textarea>
            @error('address') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
        </div>

        <div class="flex justify-end">
            <button type="submit" class="bg-[#22c55e] hover:bg-green-600 text-white font-bold py-2 px-6 rounded-lg shadow-sm transition">
                <i class="fas fa-save mr-2"></i> Simpan Area
            </button>
        </div>
    </form>
</div>
@endsection
