<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ParkingArea;
use App\Models\ParkingSlot;
use App\Models\Reservation;
use Illuminate\Http\Request;
use Carbon\Carbon;

class DashboardController extends Controller
{
    public function index()
    {
        $totalAreas = ParkingArea::count();
        $totalSlots = ParkingSlot::count();
        $slotsTersedia = ParkingSlot::where('status', 'tersedia')->count();

        // Pendapatan hari ini (reservasi yang statusnya completed hari ini)
        $revenueToday = Reservation::where('status', 'completed')
            ->whereDate('updated_at', Carbon::today())
            ->sum('total_cost');

        // Data untuk Chart.js (Pendapatan 7 hari terakhir)
        $chartDates = [];
        $chartRevenues = [];

        for ($i = 6; $i >= 0; $i--) {
            $date = Carbon::today()->subDays($i);
            $chartDates[] = $date->format('d M');
            $chartRevenues[] = Reservation::where('status', 'completed')
                ->whereDate('updated_at', $date)
                ->sum('total_cost');
        }

        return view('admin.dashboard', compact(
            'totalAreas', 'totalSlots', 'slotsTersedia', 'revenueToday',
            'chartDates', 'chartRevenues'
        ));
    }
}
