@extends('layouts.petugas')

@section('title', 'Pilih Pos Jaga')

@section('content')
<div class="mb-6">
    <h1 class="text-2xl font-bold text-[#1e3a5f]">Pilih Area Tugas</h1>
    <p class="text-gray-500 text-sm">Pilih area parkir yang akan Anda operasikan hari ini.</p>
</div>

<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
    @foreach($areas as $area)
    <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 flex flex-col justify-between hover:shadow-md transition">
        <div>
            <div class="w-12 h-12 bg-blue-50 text-[#1e3a5f] rounded-lg flex items-center justify-center text-2xl mb-4">
                <i class="fas fa-parking"></i>
            </div>
            <h2 class="text-xl font-bold text-gray-900 mb-2">{{ $area->name }}</h2>
            <p class="text-sm text-gray-500 mb-4"><i class="fas fa-map-marker-alt mr-1"></i> {{ $area->location }}</p>
            <div class="inline-block bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs font-bold mb-6">
                Total {{ $area->total_slots }} Slot
            </div>
        </div>
        <a href="{{ route('petugas.monitor', $area->id) }}" class="w-full bg-[#1e3a5f] hover:bg-[#152a45] text-white text-center font-bold py-2 rounded-lg transition shadow">
            Buka Monitor Scanner <i class="fas fa-arrow-right ml-1"></i>
        </a>
    </div>
    @endforeach
</div>
@endsection
