<?php

namespace App\Http\Controllers\Petugas;

use App\Http\Controllers\Controller;
use App\Models\ParkingArea;
use App\Models\ParkingSlot;
use App\Models\Reservation;
use App\Models\ActivityLog;
use Illuminate\Http\Request;
use Carbon\Carbon;
use Illuminate\Support\Facades\Auth;

class DashboardController extends Controller
{
    public function index()
    {
        // Petugas memilih area yang ingin dia monitor hari ini
        $areas = ParkingArea::where('status', 1)->get();
        return view('petugas.dashboard', compact('areas'));
    }

    public function monitor($id)
    {
        $area = ParkingArea::findOrFail($id);
        return view('petugas.monitor', compact('area'));
    }

   public function apiSlots($id)
    {
        // --- SISTEM PENYAPU OTOMATIS (HANGUS 30 MENIT) ---
        $expiredReservations = \App\Models\Reservation::where('status', 'reservasi')
            ->where('created_at', '<', now()->subMinutes(30))
            ->get();

        foreach ($expiredReservations as $expired) {
            $expired->update(['status' => 'dibatalkan']);
            if ($expired->slot) {
                $expired->slot->update(['status' => 'tersedia']); // Kembalikan jadi hijau
            }
        }
        // --------------------------------------------------

        $slots = \App\Models\ParkingSlot::where('area_id', $id)->orderBy('slot_code')->get();
        return response()->json($slots);
    }

    public function scanProcess(Request $request)
    {
        $request->validate([
            'qr_code' => 'required|string'
        ]);

        $bookingCode = $request->qr_code;
        $reservation = Reservation::where('booking_code', $bookingCode)->first();

        if (!$reservation) {
            return response()->json([
                'success' => false,
                'title' => 'Error!',
                'message' => 'QR Code tidak valid atau tidak terdaftar di sistem.'
            ]);
        }

        $slot = $reservation->slot;

        // LOGIKA CHECK-IN (Kendaraan Datang)
        if ($reservation->status->value === 'confirmed') {
            $reservation->update([
                'status' => 'active',
                'actual_check_in' => Carbon::now(),
            ]);

            $slot->update(['status' => 'terisi']);

            ActivityLog::create([
                'reservation_id' => $reservation->id,
                'petugas_id' => Auth::id(),
                'action' => 'Check-In: ' . $reservation->plate_number
            ]);

            return response()->json([
                'success' => true,
                'type' => 'checkin',
                'title' => 'Check-In Berhasil!',
                'message' => 'Kendaraan [ ' . $reservation->plate_number . ' ] diizinkan masuk ke Slot ' . $slot->slot_code
            ]);
        }

        // LOGIKA CHECK-OUT (Kendaraan Keluar)
        elseif ($reservation->status->value === 'active') {
            $checkOutTime = Carbon::now();
            $checkInTime = $reservation->actual_check_in;

            // Hitung durasi aktual (Pembulatan ke atas per jam)
            $duration = ceil($checkInTime->diffInMinutes($checkOutTime) / 60);
            if ($duration < 1) $duration = 1; // Minimal 1 jam

            $tarif = $slot->vehicle_type === 'mobil' ? $slot->area->price_per_hour_mobil : $slot->area->price_per_hour_motor;
            $finalCost = $duration * $tarif;

            $reservation->update([
                'status' => 'completed',
                'actual_check_out' => $checkOutTime,
                'total_cost' => $finalCost
            ]);

            $slot->update(['status' => 'tersedia']);

            ActivityLog::create([
                'reservation_id' => $reservation->id,
                'petugas_id' => Auth::id(),
                'action' => 'Check-Out: ' . $reservation->plate_number
            ]);

            return response()->json([
                'success' => true,
                'type' => 'checkout',
                'title' => 'Check-Out Selesai!',
                'message' => 'Kendaraan [ ' . $reservation->plate_number . ' ] keluar. Tagihan Final: Rp ' . number_format($finalCost, 0, ',', '.')
            ]);
        }

        // JIKA STATUS LAIN (Cancel/Selesai)
        else {
            return response()->json([
                'success' => false,
                'title' => 'Peringatan',
                'message' => 'QR Code ini sudah tidak aktif. Status saat ini: ' . strtoupper($reservation->status->value)
            ]);
        }
    }
}
