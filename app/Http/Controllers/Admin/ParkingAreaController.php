<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ParkingArea;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ParkingAreaController extends Controller
{
    public function index()
    {
        $areas = ParkingArea::orderBy('created_at', 'desc')->paginate(10);
        return view('admin.areas.index', compact('areas'));
    }

    public function create()
    {
        return view('admin.areas.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'location' => 'required|string|max:255',
            'address' => 'required|string',
            'total_slots' => 'required|integer|min:1',
            'price_per_hour_mobil' => 'required|integer|min:0',
            'price_per_hour_motor' => 'required|integer|min:0',
            'image' => 'nullable|image|mimes:jpeg,png,jpg|max:2048',
        ]);

        if ($request->hasFile('image')) {
            $imagePath = $request->file('image')->store('parking_areas', 'public');
            $validated['image'] = $imagePath;
        }

        // 1. Simpan Area Parkirnya (Beli Tanahnya)
        $area = ParkingArea::create($validated);

        // 2. OTOMATIS GENERATE SLOT (Cat Garis Parkirnya)
        // Logika: 70% untuk Mobil, 30% untuk Motor
        $total = $area->total_slots;
        $motorCount = floor($total * 0.3);
        $mobilCount = $total - $motorCount;

        for ($i = 1; $i <= $total; $i++) {
            $type = $i <= $mobilCount ? 'mobil' : 'motor';
            $prefix = $type == 'mobil' ? 'MBL-' : 'MTR-';

            \App\Models\ParkingSlot::create([
                'area_id' => $area->id,
                'slot_code' => $prefix . str_pad($i, 3, '0', STR_PAD_LEFT),
                'vehicle_type' => $type,
                'status' => 'tersedia',
                'floor' => 'Lantai Utama'
            ]);
        }

        return redirect()->route('admin.areas.index')->with('success', 'Area Parkir & ' . $total . ' Slot otomatis berhasil dibuat!');
    }

    public function edit(ParkingArea $area)
    {
        return view('admin.areas.edit', compact('area'));
    }

    public function update(Request $request, ParkingArea $area)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'location' => 'required|string|max:255',
            'address' => 'required|string',
            'total_slots' => 'required|integer|min:1',
            'price_per_hour_mobil' => 'required|integer|min:0',
            'price_per_hour_motor' => 'required|integer|min:0',
            'image' => 'nullable|image|mimes:jpeg,png,jpg|max:2048',
            'status' => 'required|boolean',
        ]);

        if ($request->hasFile('image')) {
            // Hapus gambar lama jika ada
            if ($area->image && Storage::disk('public')->exists($area->image)) {
                Storage::disk('public')->delete($area->image);
            }
            $imagePath = $request->file('image')->store('parking_areas', 'public');
            $validated['image'] = $imagePath;
        }

        $area->update($validated);

        return redirect()->route('admin.areas.index')->with('success', 'Area Parkir berhasil diperbarui!');
    }

    public function destroy(ParkingArea $area)
    {
        if ($area->image && Storage::disk('public')->exists($area->image)) {
            Storage::disk('public')->delete($area->image);
        }

        $area->delete();
        return redirect()->route('admin.areas.index')->with('success', 'Area Parkir beserta gambarnya berhasil dihapus!');
    }
}
