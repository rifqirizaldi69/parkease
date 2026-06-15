<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ParkingSlot;
use Illuminate\Http\Request;

class ParkingSlotController extends Controller
{
    public function index()
    {
        // Mengambil slot beserta relasi nama areanya
        $slots = ParkingSlot::with('area')->orderBy('area_id')->orderBy('slot_code')->paginate(20);
        return view('admin.slots.index', compact('slots'));
    }
}
