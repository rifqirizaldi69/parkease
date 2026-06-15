<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\ParkingArea;
use App\Models\ParkingSlot;
use App\Models\Reservation;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Carbon\Carbon;
use SimpleSoftwareIO\QrCode\Facades\QrCode;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Auth;

class BookingController extends Controller
{
    public function index()
    {
        // Tampilkan area parkir yang berstatus aktif
        $areas = ParkingArea::where('status', 1)->get();
        return view('user.dashboard', compact('areas'));
    }

    public function slots($id)
    {
        $area = ParkingArea::findOrFail($id);
        // Mengambil slot beserta relasi reservasi aktif untuk mengecek status secara real-time
        $slots = ParkingSlot::where('area_id', $id)->orderBy('slot_code')->get();

        return view('user.booking.slots', compact('area', 'slots'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'slot_id' => 'required|exists:parking_slots,id',
            'plate_number' => 'required|string|max:15',
            'check_in_time' => 'required|date|after_or_equal:today',
            'duration' => 'required|integer|min:1|max:24', // Jam
        ]);

        $slot = ParkingSlot::findOrFail($request->slot_id);
        $area = $slot->area;

        // Cegah booking jika slot tidak tersedia
        if ($slot->status->value !== 'tersedia') {
            return back()->with('error', 'Maaf, slot ini baru saja dipesan oleh orang lain. Silakan pilih slot lain.');
        }

        $checkIn = Carbon::parse($request->check_in_time);
        $checkOut = clone $checkIn;
        // Paksa ubah string menjadi integer agar Carbon 3 tidak menangis
        $checkOut->addHours((int) $request->duration);

        // Kalkulasi biaya (di-cast juga agar lebih aman)
        $tarif = $slot->vehicle_type === 'mobil' ? $area->price_per_hour_mobil : $area->price_per_hour_motor;
        $totalCost = $tarif * (int) $request->duration;

        // Generate Booking Code
        $bookingCode = 'BKG-' . strtoupper(Str::random(8));

        // Generate QR Code File (SVG)
        $qrContent = $bookingCode; // Data yang di-scan petugas nantinya
        $qrFileName = 'qrcodes/' . $bookingCode . '.svg';

        // Simpan file QR Code ke storage/app/public/qrcodes
        if (!Storage::disk('public')->exists('qrcodes')) {
            Storage::disk('public')->makeDirectory('qrcodes');
        }
        $qrCodeImage = QrCode::format('svg')->size(300)->margin(1)->generate($qrContent);
        Storage::disk('public')->put($qrFileName, $qrCodeImage);

        // Simpan Data Reservasi
        $reservation = Reservation::create([
            'user_id' => Auth::id(),
            'slot_id' => $slot->id,
            'booking_code' => $bookingCode,
            'plate_number' => strtoupper($request->plate_number),
            'vehicle_type' => $slot->vehicle_type,
            'check_in_time' => $checkIn,
            'check_out_time' => $checkOut,
            'status' => 'confirmed',
            'total_cost' => $totalCost,
            'qr_code_path' => $qrFileName,
        ]);

        // Update status slot
        $slot->update(['status' => 'reservasi']);

        return redirect()->route('user.booking.ticket', $reservation->id)->with('success', 'Booking berhasil! Tunjukkan QR Code ini pada petugas.');
    }

    public function ticket($id)
    {
        $reservation = Reservation::where('id', $id)->where('user_id', Auth::id())->firstOrFail();
        return view('user.booking.ticket', compact('reservation'));
    }

    // =====================================================================
    // FITUR BARU MULAI DARI SINI: HISTORY, DOWNLOAD QR, CANCEL
    // =====================================================================

    public function history()
    {
        $reservations = Reservation::with(['slot.area'])
            ->where('user_id', Auth::id())
            ->orderBy('created_at', 'desc')
            ->get();

        return view('user.booking.history', compact('reservations'));
    }

    public function downloadQr($id)
    {
        $reservation = Reservation::where('user_id', Auth::id())->findOrFail($id);
        $path = storage_path('app/public/' . $reservation->qr_code_path);

        if (file_exists($path)) {
            return response()->download($path, 'Tiket-ParkEase-' . $reservation->booking_code . '.svg');
        }

        return back()->with('error', 'File QR Code tidak ditemukan di server.');
    }

    public function cancel($id)
    {
        $reservation = Reservation::where('user_id', Auth::id())->findOrFail($id);

        $statusVal = is_object($reservation->status) ? $reservation->status->value : $reservation->status;

        if ($statusVal !== 'confirmed') {
            return back()->with('error', 'Booking tidak bisa dibatalkan karena sudah aktif atau selesai.');
        }

        // Kembalikan slot jadi hijau (tersedia)
        if ($reservation->slot) {
            $reservation->slot->update(['status' => 'tersedia']);
        }

        // Ubah status reservasi. (Catatan: Pastikan Enum di DB Anda memiliki value 'cancelled' atau 'canceled')
        $reservation->update(['status' => 'cancelled']);

        return redirect()->route('user.booking.history')->with('success', 'Booking berhasil dibatalkan secara manual! Slot telah dibuka kembali.');
    }
}
