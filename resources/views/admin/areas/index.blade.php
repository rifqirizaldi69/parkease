@extends('layouts.admin')

@section('title', 'Manajemen Area Parkir')

@section('content')
<div class="flex justify-between items-center mb-6">
    <div>
        <h1 class="text-2xl font-bold text-[#1e3a5f]">Area Parkir</h1>
        <p class="text-gray-500 text-sm">Kelola lokasi parkir kampus dan kota.</p>
    </div>
    <a href="{{ route('admin.areas.create') }}" class="bg-[#1e3a5f] hover:bg-[#152a45] text-white px-4 py-2 rounded-lg text-sm font-medium transition shadow-sm">
        <i class="fas fa-plus mr-2"></i> Tambah Area
    </a>
</div>

<div class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-left border-collapse">
            <thead>
                <tr class="bg-gray-50 border-b border-gray-200 text-sm text-[#1e3a5f] uppercase tracking-wider">
                    <th class="p-4 font-semibold">No</th>
                    <th class="p-4 font-semibold">Nama Area</th>
                    <th class="p-4 font-semibold">Lokasi</th>
                    <th class="p-4 font-semibold">Kapasitas</th>
                    <th class="p-4 font-semibold">Tarif (Mbl/Mtr)</th>
                    <th class="p-4 font-semibold text-center">Aksi</th>
                </tr>
            </thead>
            <tbody class="text-gray-700 text-sm">
                @forelse ($areas as $index => $area)
                <tr class="border-b border-gray-100 hover:bg-gray-50 transition">
                    <td class="p-4">{{ $areas->firstItem() + $index }}</td>
                    <td class="p-4 font-medium text-gray-900">{{ $area->name }}</td>
                    <td class="p-4">{{ $area->location }}</td>
                    <td class="p-4"><span class="bg-blue-100 text-blue-700 py-1 px-2 rounded-full text-xs font-bold">{{ $area->total_slots }} Slot</span></td>
                    <td class="p-4">
                        Rp{{ number_format($area->price_per_hour_mobil, 0, ',', '.') }} /
                        Rp{{ number_format($area->price_per_hour_motor, 0, ',', '.') }}
                    </td>
                    <td class="p-4 text-center">
                        <div class="flex justify-center space-x-2">
                            <a href="{{ route('admin.areas.edit', $area->id) }}" class="text-yellow-500 hover:text-yellow-600 p-2">
                                <i class="fas fa-edit"></i>
                            </a>
                            <form action="{{ route('admin.areas.destroy', $area->id) }}" method="POST" onsubmit="return confirm('Yakin ingin menghapus area ini? Slot dan reservasi terkait akan ikut terhapus!');">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="text-red-500 hover:text-red-600 p-2">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </form>
                        </div>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="6" class="p-6 text-center text-gray-500">Belum ada data area parkir.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>

    <!-- Pagination -->
    <div class="p-4 border-t border-gray-100 bg-gray-50">
        {{ $areas->links() }}
    </div>
</div>
@endsection
