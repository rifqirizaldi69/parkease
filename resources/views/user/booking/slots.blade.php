@extends('layouts.user')

@section('title', 'Pilih Slot Parkir')

@section('content')
<div class="mb-6 flex justify-between items-center">
    <div>
        <h1 class="text-2xl font-bold text-[#1e3a5f]">{{ $area->name }}</h1>
        <p class="text-gray-500 text-sm">Pilih slot parkir yang tersedia (Warna Hijau).</p>
    </div>
    <a href="{{ route('user.dashboard') }}" class="text-gray-500 hover:text-[#1e3a5f] font-medium transition">
        <i class="fas fa-arrow-left mr-1"></i> Kembali
    </a>
</div>

<!-- Komponen Alpine.js untuk Kalkulasi Harga -->
<div x-data="{
        selectedSlot: null,
        selectedType: '',
        duration: 1,
        tarifMobil: {{ $area->price_per_hour_mobil }},
        tarifMotor: {{ $area->price_per_hour_motor }},

        get totalCost() {
            let tarif = this.selectedType === 'mobil' ? this.tarifMobil : this.tarifMotor;
            return (tarif * this.duration).toLocaleString('id-ID');
        },

        selectSlot(id, type) {
            this.selectedSlot = id;
            this.selectedType = type;
        }
    }">

    <div class="flex flex-col lg:flex-row gap-8">
        <!-- Visual Grid Slot -->
        <div class="lg:w-2/3 bg-white p-6 rounded-2xl border border-gray-200 shadow-sm">
            <h3 class="text-lg font-bold mb-4 border-b pb-2"><i class="fas fa-th mr-2"></i> Denah Slot</h3>

            <div class="flex gap-4 mb-6 text-sm">
                <span class="flex items-center"><div class="w-4 h-4 bg-green-100 border-2 border-[#22c55e] rounded mr-2"></div> Tersedia</span>
                <span class="flex items-center"><div class="w-4 h-4 bg-red-100 border-2 border-red-500 rounded mr-2"></div> Terisi</span>
                <span class="flex items-center"><div class="w-4 h-4 bg-yellow-100 border-2 border-yellow-500 rounded mr-2"></div> Reservasi</span>
            </div>

            <div class="grid grid-cols-4 sm:grid-cols-5 gap-3">
                @foreach($slots as $slot)
                    @php
                        $isAvailable = $slot->status->value === 'tersedia';
                        $bgColor = $isAvailable ? 'bg-green-50 hover:bg-green-100 cursor-pointer' :
                                  ($slot->status->value === 'terisi' ? 'bg-red-50 cursor-not-allowed opacity-60' : 'bg-yellow-50 cursor-not-allowed opacity-60');
                        $borderColor = $isAvailable ? 'border-[#22c55e]' :
                                      ($slot->status->value === 'terisi' ? 'border-red-500' : 'border-yellow-500');
                        $icon = $slot->vehicle_type === 'mobil' ? 'fa-car' : 'fa-motorcycle';
                    @endphp

                    <div
                        @if($isAvailable) @click="selectSlot({{ $slot->id }}, '{{ $slot->vehicle_type }}')" @endif
                        :class="{ 'ring-4 ring-[#1e3a5f] bg-blue-50': selectedSlot === {{ $slot->id }} }"
                        class="border-2 {{ $borderColor }} {{ $bgColor }} rounded-xl p-3 flex flex-col items-center justify-center transition-all duration-200 aspect-square">
                        <i class="fas {{ $icon }} text-2xl text-gray-700 mb-1"></i>
                        <span class="font-bold text-gray-900 text-sm">{{ $slot->slot_code }}</span>
                    </div>
                @endforeach
            </div>
        </div>

        <!-- Form Booking -->
        <div class="lg:w-1/3">
            <div class="bg-white p-6 rounded-2xl border border-[#1e3a5f] shadow-lg sticky top-6">
                <h3 class="text-xl font-bold text-[#1e3a5f] mb-4">Detail Booking</h3>

                <form action="{{ route('user.booking.store') }}" method="POST" id="bookingForm">
                    @csrf
                    <!-- Hidden input for Alpine selected slot -->
                    <input type="hidden" name="slot_id" :value="selectedSlot" required>

                    <div class="mb-4">
                        <label class="block text-sm font-medium text-gray-700 mb-1">Slot Terpilih</label>
                        <div x-show="!selectedSlot" class="text-red-500 text-sm font-semibold p-2 bg-red-50 rounded border border-red-200">
                            Pilih slot dari denah di samping terlebih dahulu!
                        </div>
                        <div x-show="selectedSlot" class="p-3 bg-blue-50 border border-blue-200 rounded-lg font-bold text-[#1e3a5f] text-center text-lg">
                            Slot ID: <span x-text="selectedSlot"></span> (<span x-text="selectedType.toUpperCase()"></span>)
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="plate_number" class="block text-sm font-medium text-gray-700 mb-1">Plat Nomor *</label>
                        <input type="text" id="plate_number" name="plate_number" value="{{ Auth::user()->no_kendaraan }}" required placeholder="Contoh: R 1234 AB" class="w-full rounded-lg border-gray-300 uppercase shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                    </div>

                    <div class="mb-4">
                        <label for="check_in_time" class="block text-sm font-medium text-gray-700 mb-1">Estimasi Jam Masuk *</label>
                        <input type="datetime-local" id="check_in_time" name="check_in_time" required class="w-full rounded-lg border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                    </div>

                    <div class="mb-6">
                        <label for="duration" class="block text-sm font-medium text-gray-700 mb-1">Durasi Parkir (Jam) *</label>
                        <input type="number" id="duration" name="duration" x-model.number="duration" required min="1" max="24" class="w-full rounded-lg border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                    </div>

                    <div class="border-t border-gray-200 pt-4 mb-6">
                        <div class="flex justify-between items-center text-lg font-bold">
                            <span class="text-gray-700">Estimasi Biaya:</span>
                            <span class="text-[#22c55e]" x-show="selectedSlot">Rp <span x-text="totalCost"></span></span>
                            <span class="text-gray-400 text-sm" x-show="!selectedSlot">Pilih slot</span>
                        </div>
                    </div>

                    <button type="submit" :disabled="!selectedSlot" :class="!selectedSlot ? 'bg-gray-400 cursor-not-allowed' : 'bg-[#1e3a5f] hover:bg-[#152a45]'" class="w-full text-white font-bold py-3 rounded-xl shadow-md transition duration-200 flex justify-center items-center">
                        <i class="fas fa-qrcode mr-2"></i> Konfirmasi & Buat Tiket
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    // Set default datetime ke waktu sekarang untuk form HTML
    document.addEventListener('DOMContentLoaded', function() {
        const now = new Date();
        now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
        document.getElementById('check_in_time').value = now.toISOString().slice(0,16);
    });
</script>
@endsection
