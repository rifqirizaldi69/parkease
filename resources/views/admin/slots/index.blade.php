@extends('layouts.admin')

@section('title', 'Daftar Slot Parkir')

@section('content')
<div class="mb-6">
    <h1 class="text-2xl font-bold text-[#1e3a5f]">Semua Slot Parkir</h1>
    <p class="text-gray-500 text-sm">Monitor status slot dari seluruh area parkir.</p>
</div>

<div class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-left border-collapse">
            <thead>
                <tr class="bg-gray-50 border-b border-gray-200 text-sm text-[#1e3a5f] uppercase tracking-wider">
                    <th class="p-4 font-semibold">Area Lokasi</th>
                    <th class="p-4 font-semibold">Kode Slot</th>
                    <th class="p-4 font-semibold">Jenis</th>
                    <th class="p-4 font-semibold">Status Saat Ini</th>
                </tr>
            </thead>
            <tbody class="text-gray-700 text-sm">
                @foreach ($slots as $slot)
                <tr class="border-b border-gray-100 hover:bg-gray-50">
                    <td class="p-4 font-medium">{{ $slot->area->name }}</td>
                    <td class="p-4 font-bold text-gray-900">{{ $slot->slot_code }}</td>
                    <td class="p-4 capitalize"><i class="fas {{ $slot->vehicle_type === 'mobil' ? 'fa-car text-blue-500' : 'fa-motorcycle text-green-500' }} mr-2"></i>{{ $slot->vehicle_type }}</td>
                    <td class="p-4">
                        <span class="px-3 py-1 rounded-full text-xs font-bold
                            {{ $slot->status->value === 'tersedia' ? 'bg-green-100 text-green-700' :
                               ($slot->status->value === 'terisi' ? 'bg-red-100 text-red-700' : 'bg-yellow-100 text-yellow-700') }}">
                            {{ strtoupper($slot->status->value) }}
                        </span>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
    <div class="p-4 border-t border-gray-100 bg-gray-50">{{ $slots->links() }}</div>
</div>
@endsection
