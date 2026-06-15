@extends('layouts.user')

@section('title', 'Tiket Parkir Anda')

@section('content')
<div class="max-w-2xl mx-auto">
    <div class="mb-6 text-center">
        <h1 class="text-2xl font-bold text-[#1e3a5f]">Reservasi Berhasil!</h1>
        <p class="text-gray-500">Tunjukkan tiket ini kepada petugas di pintu masuk.</p>
    </div>

    <!-- Ticket Card -->
    <div class="bg-white rounded-3xl shadow-xl border border-gray-100 overflow-hidden relative print:shadow-none print:border-none">

        <!-- Decorative holes for ticket style -->
        <div class="absolute -left-4 top-1/2 w-8 h-8 bg-gray-50 rounded-full transform -translate-y-1/2 shadow-inner print:hidden"></div>
        <div class="absolute -right-4 top-1/2 w-8 h-8 bg-gray-50 rounded-full transform -translate-y-1/2 shadow-inner print:hidden"></div>

        <div class="bg-[#1e3a5f] text-white p-6 text-center">
            <h2 class="text-2xl font-black tracking-widest">{{ $reservation->slot->area->name }}</h2>
            <p class="text-blue-200 text-sm mt-1">{{ $reservation->slot->area->address }}</p>
        </div>

        <div class="p-8 border-b-2 border-dashed border-gray-200 flex flex-col items-center justify-center">
            <!-- QR Code Render dari Storage -->
            <div class="p-4 bg-white border-4 border-[#1e3a5f] rounded-2xl mb-4">
                <img src="{{ asset('storage/' . $reservation->qr_code_path) }}" alt="QR Code" class="w-48 h-48">
            </div>
            <p class="font-mono font-bold text-xl text-gray-800 tracking-widest">{{ $reservation->booking_code }}</p>
            <span class="mt-2 px-3 py-1 bg-green-100 text-green-700 font-bold rounded-full text-xs uppercase">
                {{ $reservation->status->value }}
            </span>
        </div>

        <div class="p-6 grid grid-cols-2 gap-y-6 gap-x-4 bg-gray-50">
            <div>
                <p class="text-xs text-gray-500 uppercase font-bold">Plat Nomor</p>
                <p class="font-bold text-gray-900 text-lg">{{ $reservation->plate_number }}</p>
            </div>
            <div>
                <p class="text-xs text-gray-500 uppercase font-bold">Kendaraan</p>
                <p class="font-bold text-gray-900 text-lg capitalize"><i class="fas {{ $reservation->vehicle_type === 'mobil' ? 'fa-car' : 'fa-motorcycle' }} text-[#1e3a5f] mr-1"></i> {{ $reservation->vehicle_type }}</p>
            </div>
            <div>
                <p class="text-xs text-gray-500 uppercase font-bold">Slot Parkir</p>
                <p class="font-black text-[#22c55e] text-2xl">{{ $reservation->slot->slot_code }}</p>
            </div>
            <div>
                <p class="text-xs text-gray-500 uppercase font-bold">Total Estimasi</p>
                <p class="font-bold text-gray-900 text-lg">Rp {{ number_format($reservation->total_cost, 0, ',', '.') }}</p>
            </div>
            <div class="col-span-2">
                <p class="text-xs text-gray-500 uppercase font-bold">Waktu Booking</p>
                <p class="font-medium text-gray-800">
                    {{ $reservation->check_in_time->format('d M Y, H:i') }} <span class="text-gray-400 mx-1">s/d</span> {{ $reservation->check_out_time->format('H:i') }}
                </p>
            </div>
        </div>
    </div>

    <div class="mt-8 flex flex-col sm:flex-row justify-center items-center gap-4">

            <a href="{{ route('user.dashboard') }}" class="bg-gray-100 hover:bg-gray-200 text-gray-700 font-bold py-3 px-6 rounded-xl transition shadow-sm w-full sm:w-auto text-center">
                Kembali
            </a>

            <a href="{{ route('user.booking.download', $reservation->id) }}" class="bg-green-50 hover:bg-green-100 text-[#22c55e] border border-green-200 font-bold py-3 px-6 rounded-xl transition shadow-sm w-full sm:w-auto text-center">
                <i class="fas fa-download mr-2"></i> Unduh QR
            </a>

            @if($reservation->status === 'reservasi')
                <form action="{{ route('user.booking.cancel', $reservation->id) }}" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin membatalkan pemesanan slot ini? Slot akan hangus.');" class="w-full sm:w-auto m-0">
                    @csrf
                    @method('PUT')
                    <button type="submit" class="w-full bg-red-50 hover:bg-red-100 text-red-600 border border-red-200 font-bold py-3 px-6 rounded-xl transition shadow-sm">
                        <i class="fas fa-times mr-2"></i> Batalkan
                    </button>
                </form>
            @endif

        </div>
</div>
@endsection
