@extends('layouts.user')

@section('title', 'Riwayat Transaksi')

@section('content')
<div class="max-w-6xl mx-auto">

    <div class="mb-8 flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
        <div>
            <h1 class="text-3xl font-black text-[#1e3a5f]">Riwayat Transaksi</h1>
            <p class="text-gray-500 text-sm mt-1">Pantau semua aktivitas pemesanan slot parkir Anda di sini.</p>
        </div>
        <div class="flex space-x-3">
            <a href="{{ route('user.dashboard') }}" class="bg-gray-200 hover:bg-gray-300 text-gray-800 px-5 py-2 rounded-xl font-bold text-sm transition shadow-sm">
                <i class="fas fa-arrow-left mr-2"></i>Kembali
            </a>
            <a href="{{ route('user.dashboard') }}" class="bg-[#1e3a5f] hover:bg-[#152a45] text-white px-5 py-2 rounded-xl font-bold text-sm transition shadow-md">
                <i class="fas fa-plus mr-2"></i>Booking Baru
            </a>
        </div>
    </div>

    @if(session('success'))
        <div class="mb-6 bg-green-100 border-l-4 border-green-500 text-green-700 p-4 rounded-r-xl shadow-sm">
            <p class="font-bold"><i class="fas fa-check-circle mr-2"></i> {{ session('success') }}</p>
        </div>
    @endif
    @if(session('error'))
        <div class="mb-6 bg-red-100 border-l-4 border-red-500 text-red-700 p-4 rounded-r-xl shadow-sm">
            <p class="font-bold"><i class="fas fa-exclamation-circle mr-2"></i> {{ session('error') }}</p>
        </div>
    @endif

    <div class="bg-white rounded-3xl border border-gray-100 shadow-sm overflow-hidden">
        @if($reservations->isEmpty())
            <div class="p-12 text-center">
                <div class="w-20 h-20 bg-gray-50 rounded-full flex items-center justify-center mx-auto mb-4 text-gray-400 text-3xl">
                    <i class="fas fa-receipt"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-800 mb-2">Belum Ada Riwayat</h3>
                <p class="text-gray-500 mb-6">Anda belum pernah melakukan pemesanan slot parkir.</p>
            </div>
        @else
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-gray-50 border-b border-gray-100 text-xs text-[#1e3a5f] font-bold uppercase tracking-wider">
                            <th class="p-5">Lokasi & Waktu</th>
                            <th class="p-5">Batas Waktu (30 Menit)</th>
                            <th class="p-5">Status</th>
                            <th class="p-5 text-right">Aksi</th>
                        </tr>
                    </thead>
                    <tbody class="text-sm divide-y divide-gray-100">
                        @foreach($reservations as $book)
                        @php
                            $statusVal = is_object($book->status) ? strtolower($book->status->value) : strtolower($book->status);
                            // Waktu kedaluwarsa = created_at + 30 menit
                            $expiryTime = \Carbon\Carbon::parse($book->created_at)->addMinutes(30)->timestamp * 1000;
                        @endphp
                        <tr class="hover:bg-gray-50 transition">
                            <td class="p-5">
                                <p class="font-bold text-[#1e3a5f] text-base">{{ $book->slot->area->name ?? 'Area Parkir' }}</p>
                                <span class="inline-block mt-1 bg-gray-100 text-gray-700 px-2 py-0.5 rounded text-xs font-bold border border-gray-200">
                                    Slot: {{ $book->slot->slot_code ?? '-' }}
                                </span>
                            </td>

                            <td class="p-5">
                                @if($statusVal === 'confirmed')
                                    <div class="flex items-center text-red-600 font-bold bg-red-50 px-3 py-2 rounded-lg inline-block border border-red-100">
                                        <i class="fas fa-stopwatch mr-2 animate-pulse"></i>
                                        <span class="countdown-timer text-sm tracking-wide" data-expiry="{{ $expiryTime }}">Menghitung...</span>
                                    </div>
                                @else
                                    <span class="text-gray-400 italic text-xs">-</span>
                                @endif
                            </td>

                            <td class="p-5">
                                @if($statusVal === 'confirmed')
                                    <span class="bg-yellow-100 text-yellow-700 font-bold px-3 py-1 rounded-full text-xs"><i class="fas fa-hourglass-half mr-1"></i> Menunggu</span>
                                @elseif(in_array($statusVal, ['aktif', 'active']))
                                    <span class="bg-blue-100 text-blue-700 font-bold px-3 py-1 rounded-full text-xs"><i class="fas fa-car mr-1"></i> Sedang Parkir</span>
                                @elseif(in_array($statusVal, ['selesai', 'completed']))
                                    <span class="bg-green-100 text-green-700 font-bold px-3 py-1 rounded-full text-xs"><i class="fas fa-check mr-1"></i> Selesai</span>
                                @else
                                    <span class="bg-gray-100 text-gray-500 font-bold px-3 py-1 rounded-full text-xs"><i class="fas fa-times mr-1"></i> Dibatalkan</span>
                                @endif
                            </td>

                            <td class="p-5 flex justify-end space-x-2 items-center">
                                @if(in_array($statusVal, ['confirmed', 'aktif', 'active', 'selesai', 'completed']))
                                    <a href="{{ route('user.booking.ticket', $book->id) }}" class="bg-blue-50 hover:bg-blue-100 text-blue-600 p-2 rounded-lg transition shadow-sm border border-blue-100" title="Lihat Tiket & QR">
                                        <i class="fas fa-ticket-alt"></i>
                                    </a>
                                @endif

                                @if(in_array($statusVal, ['confirmed', 'aktif', 'active']))
                                    <a href="{{ route('user.booking.download', $book->id) }}" class="bg-green-50 hover:bg-green-100 text-green-600 p-2 rounded-lg transition shadow-sm border border-green-100" title="Unduh QR Code">
                                        <i class="fas fa-download"></i>
                                    </a>
                                @endif

                                @if($statusVal === 'confirmed')
                                    <form action="{{ route('user.booking.cancel', $book->id) }}" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin membatalkan booking ini?');" class="m-0">
                                        @csrf
                                        @method('PUT')
                                        <button type="submit" class="bg-red-50 hover:bg-red-100 text-red-600 p-2 rounded-lg transition shadow-sm border border-red-100" title="Batalkan Booking">
                                            <i class="fas fa-trash-alt"></i>
                                        </button>
                                    </form>
                                @endif
                            </td>
                        </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        @endif
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const timers = document.querySelectorAll('.countdown-timer');

        function updateTimers() {
            const now = new Date().getTime();

            timers.forEach(timer => {
                const expiry = parseInt(timer.getAttribute('data-expiry'));
                const distance = expiry - now;

                if (distance < 0) {
                    timer.innerHTML = "WAKTU HABIS!";
                    timer.parentElement.classList.remove('bg-red-50', 'text-red-600', 'border-red-100');
                    timer.parentElement.classList.add('bg-gray-100', 'text-gray-500', 'border-gray-200');
                    timer.previousElementSibling.classList.remove('animate-pulse');
                } else {
                    const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
                    const seconds = Math.floor((distance % (1000 * 60)) / 1000);

                    // Format agar selalu dua digit (contoh: 09:05)
                    const mDisplay = minutes < 10 ? "0" + minutes : minutes;
                    const sDisplay = seconds < 10 ? "0" + seconds : seconds;

                    timer.innerHTML = mDisplay + "m " + sDisplay + "s";
                }
            });
        }

        // Jalankan setiap detik
        updateTimers();
        setInterval(updateTimers, 1000);
    });
</script>
@endsection
