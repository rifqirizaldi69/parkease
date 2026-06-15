@extends('layouts.petugas')

@section('title', 'Monitor & Scanner Area ' . $area->name)

@section('content')
<div class="flex flex-col lg:flex-row gap-6" x-data="parkingMonitor()">

    <!-- Bagian Kamera Scanner (Kiri) -->
    <div class="lg:w-1/3">
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden sticky top-6">
            <div class="bg-[#1e3a5f] p-4 text-white">
                <h3 class="font-bold text-lg"><i class="fas fa-qrcode mr-2"></i> Kamera Scanner</h3>
                <p class="text-xs text-blue-200">Arahkan QR tiket ke kamera.</p>
            </div>

            <div class="p-4 bg-gray-50">
                <!-- Target render kamera -->
                <div id="qr-reader" class="w-full border-2 border-dashed border-gray-300 rounded-lg overflow-hidden bg-black min-h-[250px]"></div>

                <div class="mt-4 text-center text-sm text-gray-500" x-show="isProcessing">
                    <i class="fas fa-spinner fa-spin mr-1 text-[#22c55e]"></i> Memproses tiket...
                </div>
            </div>
        </div>
    </div>

    <!-- Bagian Grid Realtime (Kanan) -->
    <div class="lg:w-2/3 bg-white p-6 rounded-xl border border-gray-200 shadow-sm">
        <div class="flex justify-between items-center mb-6 border-b pb-4">
            <div>
                <h3 class="text-xl font-bold text-[#1e3a5f]">{{ $area->name }}</h3>
                <p class="text-xs text-gray-400">Live View &bull; Update setiap 30 detik</p>
            </div>
            <button @click="fetchSlots()" class="bg-gray-100 hover:bg-gray-200 text-gray-700 px-3 py-1 rounded-lg text-sm transition">
                <i class="fas fa-sync-alt" :class="{'fa-spin': isFetching}"></i> Refresh Manual
            </button>
        </div>

        <!-- Indikator Warna -->
        <div class="flex flex-wrap gap-4 mb-6 text-sm font-medium">
            <span class="flex items-center"><div class="w-4 h-4 bg-green-100 border-2 border-[#22c55e] rounded mr-2"></div> Tersedia</span>
            <span class="flex items-center"><div class="w-4 h-4 bg-red-100 border-2 border-red-500 rounded mr-2"></div> Terisi (Di Lokasi)</span>
            <span class="flex items-center"><div class="w-4 h-4 bg-yellow-100 border-2 border-yellow-500 rounded mr-2"></div> Reservasi (OTW)</span>
        </div>

        <!-- Grid Slots Render dari Alpine -->
        <div class="grid grid-cols-3 sm:grid-cols-4 md:grid-cols-5 gap-3">
            <template x-for="slot in slots" :key="slot.id">
                <div class="border-2 rounded-xl p-3 flex flex-col items-center justify-center transition-colors aspect-square shadow-sm"
                     :class="{
                         'border-[#22c55e] bg-green-50': slot.status === 'tersedia',
                         'border-red-500 bg-red-50 opacity-80': slot.status === 'terisi',
                         'border-yellow-500 bg-yellow-50': slot.status === 'reservasi'
                     }">
                    <i class="fas text-2xl mb-1"
                       :class="{
                           'fa-car text-gray-700': slot.vehicle_type === 'mobil',
                           'fa-motorcycle text-gray-700': slot.vehicle_type === 'motor',
                           'text-green-600': slot.status === 'tersedia',
                           'text-red-600': slot.status === 'terisi',
                           'text-yellow-600': slot.status === 'reservasi'
                       }"></i>
                    <span class="font-bold text-sm"
                          :class="slot.status === 'tersedia' ? 'text-green-800' : (slot.status === 'terisi' ? 'text-red-800' : 'text-yellow-800')"
                          x-text="slot.slot_code"></span>
                </div>
            </template>
        </div>

        <!-- Loading State Pertama Kali -->
        <div x-show="slots.length === 0" class="text-center py-10 text-gray-500">
            <i class="fas fa-spinner fa-spin text-3xl mb-3 text-[#22c55e]"></i>
            <p>Memuat data slot real-time...</p>
        </div>
    </div>
</div>

<!-- Logika Aplikasi Kamera & Polling -->
<script>
document.addEventListener('alpine:init', () => {
    Alpine.data('parkingMonitor', () => ({
        slots: [],
        areaId: {{ $area->id }},
        isFetching: false,
        isProcessing: false,
        qrScanner: null,

        init() {
            this.fetchSlots();

            // Polling setiap 30 detik (30000 ms) sesuai permintaan spesifikasi
            setInterval(() => {
                this.fetchSlots();
            }, 30000);

            // Inisialisasi Kamera HTML5 QR Code setelah DOM siap
            setTimeout(() => {
                this.initScanner();
            }, 500);
        },

        fetchSlots() {
            this.isFetching = true;
            fetch(`/petugas/area/${this.areaId}/api-slots`)
                .then(res => res.json())
                .then(data => {
                    this.slots = data;
                    this.isFetching = false;
                })
                .catch(err => {
                    console.error('Gagal mengambil data:', err);
                    this.isFetching = false;
                });
        },

        initScanner() {
            // Gunakan library html5-qrcode
            this.qrScanner = new Html5QrcodeScanner("qr-reader", {
                fps: 10,
                qrbox: {width: 250, height: 250},
                aspectRatio: 1.0,
                supportedScanTypes: [Html5QrcodeScanType.SCAN_TYPE_CAMERA]
            }, false);

            this.qrScanner.render(this.onScanSuccess.bind(this), this.onScanFailure.bind(this));
        },

        onScanSuccess(decodedText, decodedResult) {
            // Cegah scan berulang jika sedang memproses
            if (this.isProcessing) return;

            this.isProcessing = true;
            this.qrScanner.pause(true); // Pause kamera sementara

            // Kirim request ke backend
            fetch('{{ route('petugas.scan.process') }}', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content'),
                    'Accept': 'application/json'
                },
                body: JSON.stringify({ qr_code: decodedText })
            })
            .then(res => res.json())
            .then(data => {
                this.isProcessing = false;

                // Trigger Sweet Alert (Toast/Popup)
                Swal.fire({
                    icon: data.success ? 'success' : 'error',
                    title: data.title,
                    text: data.message,
                    confirmButtonColor: '#1e3a5f',
                    timer: data.success ? 4000 : null
                }).then(() => {
                    this.qrScanner.resume(); // Lanjutkan kamera
                    this.fetchSlots(); // Refresh grid untuk update warna instan
                });
            })
            .catch(error => {
                this.isProcessing = false;
                Swal.fire('Error Sistem', 'Gagal memproses tiket. Periksa koneksi jaringan.', 'error')
                .then(() => this.qrScanner.resume());
            });
        },

        onScanFailure(error) {
            // Diabaikan, dipanggil terus-menerus setiap frame yang tidak ada QR-nya
        }
    }));
});
</script>
@endsection
