@extends('layouts.admin')

@section('title', 'Log Aktivitas Petugas')

@section('content')
<div class="mb-6 flex justify-between items-center">
    <div>
        <h1 class="text-2xl font-bold text-[#1e3a5f]">Log Aktivitas Lapangan</h1>
        <p class="text-gray-500 text-sm">Pantau riwayat scan QR check-in dan check-out dari petugas.</p>
    </div>
</div>

<div class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-left border-collapse">
            <thead>
                <tr class="bg-gray-50 border-b border-gray-200 text-sm text-[#1e3a5f] uppercase tracking-wider">
                    <th class="p-4 font-semibold">Waktu</th>
                    <th class="p-4 font-semibold">Petugas</th>
                    <th class="p-4 font-semibold">Aksi / Keterangan</th>
                    <th class="p-4 font-semibold">Kode Booking</th>
                </tr>
            </thead>
            <tbody class="text-gray-700 text-sm">
                @forelse ($logs as $log)
                <tr class="border-b border-gray-100 hover:bg-gray-50 transition">
                    <td class="p-4 whitespace-nowrap">
                        <span class="font-medium">{{ $log->created_at->format('d M Y') }}</span><br>
                        <span class="text-xs text-gray-500">{{ $log->created_at->format('H:i:s') }} WIB</span>
                    </td>
                    <td class="p-4 font-medium text-[#1e3a5f]">
                        <i class="fas fa-user-shield text-gray-400 mr-2"></i>{{ $log->petugas->name }}
                    </td>
                    <td class="p-4">
                        @if(str_contains($log->action, 'Check-In'))
                            <span class="px-2 py-1 bg-blue-100 text-blue-700 rounded-md text-xs font-bold mr-2">MASUK</span>
                        @else
                            <span class="px-2 py-1 bg-green-100 text-green-700 rounded-md text-xs font-bold mr-2">KELUAR</span>
                        @endif
                        {{ $log->action }}
                    </td>
                    <td class="p-4 font-mono font-bold text-gray-900">
                        {{ $log->reservation ? $log->reservation->booking_code : '-' }}
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="4" class="p-6 text-center text-gray-500">Belum ada aktivitas terekam di sistem.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>

    <div class="p-4 border-t border-gray-100 bg-gray-50">
        {{ $logs->links() }}
    </div>
</div>
@endsection
