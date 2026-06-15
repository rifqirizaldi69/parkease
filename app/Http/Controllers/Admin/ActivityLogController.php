<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use Illuminate\Http\Request;

class ActivityLogController extends Controller
{
    public function index()
    {
        // Mengambil log terbaru beserta relasi nama petugas dan reservasi
        $logs = ActivityLog::with(['petugas', 'reservation'])
                ->orderBy('created_at', 'desc')
                ->paginate(15);

        return view('admin.logs.index', compact('logs'));
    }
}
