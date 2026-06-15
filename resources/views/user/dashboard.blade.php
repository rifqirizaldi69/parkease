@extends('layouts.user')

@section('title', 'Pilih Area Parkir')

@section('content')
<div class="mb-8 text-center">
    <h1 class="text-3xl font-extrabold text-[#1e3a5f] mb-2">Mau Parkir di Mana Hari Ini?</h1>
    <p class="text-gray-500">Pilih lokasi dan booking slot Anda tanpa antre.</p>
</div>

<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
    @foreach($areas as $area)
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden hover:shadow-lg transition-shadow duration-300">
        @if($area->image)
            <img src="{{ asset('storage/' . $area->image) }}" alt="{{ $area->name }}" class="w-full h-48 object-cover">
        @else
            <div class="w-full h-48 bg-[#1e3a5f] flex items-center justify-center">
                <i class="fas fa-parking text-5xl text-white opacity-50"></i>
            </div>
        @endif

        <div class="p-6">
            <h2 class="text-xl font-bold text-gray-900 mb-1">{{ $area->name }}</h2>
            <p class="text-sm text-gray-500 mb-4"><i class="fas fa-map-marker-alt text-red-500 mr-1"></i> {{ $area->location }}</p>

            <div class="flex justify-between text-sm mb-4 bg-gray-50 p-3 rounded-lg">
                <div class="text-center">
                    <span class="block text-gray-500 text-xs">Tarif Mobil</span>
                    <span class="font-bold text-[#1e3a5f]">Rp{{ number_format($area->price_per_hour_mobil, 0, ',', '.') }}/jam</span>
                </div>
                <div class="text-center border-l border-gray-200 pl-4">
                    <span class="block text-gray-500 text-xs">Tarif Motor</span>
                    <span class="font-bold text-[#1e3a5f]">Rp{{ number_format($area->price_per_hour_motor, 0, ',', '.') }}/jam</span>
                </div>
            </div>

            <a href="{{ route('user.booking.slots', $area->id) }}" class="block w-full bg-[#22c55e] hover:bg-green-600 text-white text-center font-bold py-3 rounded-xl transition">
                Lihat & Booking Slot <i class="fas fa-arrow-right ml-1"></i>
            </a>
        </div>
    </div>
    @endforeach
</div>
@endsection
