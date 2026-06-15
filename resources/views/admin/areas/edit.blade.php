@extends('layouts.admin')

@section('title', 'Edit Area Parkir')

@section('content')
<div class="mb-6 flex justify-between items-center">
    <div>
        <h1 class="text-2xl font-bold text-[#1e3a5f]">Edit Area Parkir</h1>
        <p class="text-gray-500 text-sm">Perbarui informasi area {{ $area->name }}.</p>
    </div>
    <a href="{{ route('admin.areas.index') }}" class="text-gray-500 hover:text-gray-700 transition">
        <i class="fas fa-arrow-left mr-1"></i> Kembali
    </a>
</div>

<div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
    <form action="{{ route('admin.areas.update', $area->id) }}" method="POST" enctype="multipart/form-data">
        @csrf
        @method('PUT')

        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
            <!-- Nama Area -->
            <div>
                <label for="name" class="block text-sm font-medium text-gray-700 mb-1">Nama Area *</label>
                <input type="text" id="name" name="name" value="{{ old('name', $area->name) }}" required class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
            </div>

            <!-- Lokasi -->
            <div>
                <label for="location" class="block text-sm font-medium text-gray-700 mb-1">Lokasi Singkat *</label>
                <input type="text" id="location" name="location" value="{{ old('location', $area->location) }}" required class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
            </div>

            <!-- Total Slot -->
            <div>
                <label for="total_slots" class="block text-sm font-medium text-gray-700 mb-1">Total Kapasitas Slot *</label>
                <input type="number" id="total_slots" name="total_slots" value="{{ old('total_slots', $area->total_slots) }}" required min="1" class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
            </div>

            <!-- Status -->
            <div>
                <label for="status" class="block text-sm font-medium text-gray-700 mb-1">Status Operasional *</label>
                <select id="status" name="status" class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                    <option value="1" {{ old('status', $area->status) == 1 ? 'selected' : '' }}>Aktif</option>
                    <option value="0" {{ old('status', $area->status) == 0 ? 'selected' : '' }}>Nonaktif</option>
                </select>
            </div>

            <!-- Tarif Mobil -->
            <div>
                <label for="price_per_hour_mobil" class="block text-sm font-medium text-gray-700 mb-1">Tarif Mobil (Rp/Jam) *</label>
                <input type="number" id="price_per_hour_mobil" name="price_per_hour_mobil" value="{{ old('price_per_hour_mobil', $area->price_per_hour_mobil) }}" required min="0" class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
            </div>

            <!-- Tarif Motor -->
            <div>
                <label for="price_per_hour_motor" class="block text-sm font-medium text-gray-700 mb-1">Tarif Motor (Rp/Jam) *</label>
                <input type="number" id="price_per_hour_motor" name="price_per_hour_motor" value="{{ old('price_per_hour_motor', $area->price_per_hour_motor) }}" required min="0" class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
            </div>
        </div>

        <!-- Alamat Lengkap -->
        <div class="mb-6">
            <label for="address" class="block text-sm font-medium text-gray-700 mb-1">Alamat Lengkap *</label>
            <textarea id="address" name="address" rows="3" required class="w-full rounded-md border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">{{ old('address', $area->address) }}</textarea>
        </div>

        <!-- Foto Upload -->
        <div class="mb-6 p-4 bg-gray-50 rounded-lg border border-gray-200 flex items-center gap-4">
            @if($area->image)
                <img src="{{ asset('storage/' . $area->image) }}" alt="Foto Area" class="w-24 h-24 object-cover rounded-md shadow">
            @else
                <div class="w-24 h-24 bg-gray-200 rounded-md flex items-center justify-center text-gray-400">
                    <i class="fas fa-image text-3xl"></i>
                </div>
            @endif
            <div class="flex-1">
                <label for="image" class="block text-sm font-medium text-gray-700 mb-1">Ganti Foto Area (Opsional)</label>
                <input type="file" id="image" name="image" accept="image/*" class="w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-md file:border-0 file:text-sm file:font-semibold file:bg-blue-50 file:text-blue-700 hover:file:bg-blue-100">
                <p class="text-xs text-gray-500 mt-1">Biarkan kosong jika tidak ingin mengubah foto.</p>
            </div>
        </div>

        <div class="flex justify-end">
            <button type="submit" class="bg-[#1e3a5f] hover:bg-[#152a45] text-white font-bold py-2 px-6 rounded-lg shadow-sm transition">
                <i class="fas fa-save mr-2"></i> Update Area
            </button>
        </div>
    </form>
</div>
@endsection
