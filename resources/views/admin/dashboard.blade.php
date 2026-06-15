@extends('layouts.admin')

@section('title', 'Dashboard')

@section('content')
<div class="mb-6">
    <h1 class="text-2xl font-bold text-[#1e3a5f]">Dashboard Super Admin</h1>
    <p class="text-gray-500 text-sm">Ringkasan aktivitas ParkEase hari ini.</p>
</div>

<!-- Statistik Cards -->
<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
    <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-100 flex items-center transition hover:shadow-md">
        <div class="p-3 rounded-full bg-blue-100 text-blue-600 mr-4">
            <i class="fas fa-map-signs fa-fw text-xl"></i>
        </div>
        <div>
            <p class="text-sm text-gray-500 font-medium">Total Area</p>
            <p class="text-2xl font-bold text-gray-800">{{ $totalAreas }}</p>
        </div>
    </div>

    <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-100 flex items-center transition hover:shadow-md">
        <div class="p-3 rounded-full bg-purple-100 text-purple-600 mr-4">
            <i class="fas fa-car-side fa-fw text-xl"></i>
        </div>
        <div>
            <p class="text-sm text-gray-500 font-medium">Total Slot</p>
            <p class="text-2xl font-bold text-gray-800">{{ $totalSlots }}</p>
        </div>
    </div>

    <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-100 flex items-center transition hover:shadow-md">
        <div class="p-3 rounded-full bg-green-100 text-[#22c55e] mr-4">
            <i class="fas fa-check-circle fa-fw text-xl"></i>
        </div>
        <div>
            <p class="text-sm text-gray-500 font-medium">Slot Tersedia</p>
            <p class="text-2xl font-bold text-gray-800">{{ $slotsTersedia }}</p>
        </div>
    </div>

    <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-100 flex items-center transition hover:shadow-md">
        <div class="p-3 rounded-full bg-yellow-100 text-yellow-600 mr-4">
            <i class="fas fa-wallet fa-fw text-xl"></i>
        </div>
        <div>
            <p class="text-sm text-gray-500 font-medium">Pendapatan Hari Ini</p>
            <p class="text-2xl font-bold text-gray-800">Rp {{ number_format($revenueToday, 0, ',', '.') }}</p>
        </div>
    </div>
</div>

<!-- Chart -->
<div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
    <h2 class="text-lg font-bold text-[#1e3a5f] mb-4">Grafik Pendapatan (7 Hari Terakhir)</h2>
    <div class="relative h-72 w-full">
        <canvas id="revenueChart"></canvas>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        const ctx = document.getElementById('revenueChart').getContext('2d');
        const revenueChart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: {!! json_encode($chartDates) !!},
                datasets: [{
                    label: 'Pendapatan (Rp)',
                    data: {!! json_encode($chartRevenues) !!},
                    borderColor: '#22c55e',
                    backgroundColor: 'rgba(34, 197, 94, 0.1)',
                    borderWidth: 2,
                    fill: true,
                    tension: 0.4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    y: { beginAtZero: true }
                }
            }
        });
    });
</script>
@endsection
