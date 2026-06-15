<?php

namespace App\Models;

use App\Enums\ReservationStatus;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Reservation extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id', 'slot_id', 'booking_code', 'plate_number',
        'vehicle_type', 'check_in_time', 'check_out_time',
        'actual_check_in', 'actual_check_out', 'status',
        'total_cost', 'qr_code_path'
    ];

    protected $casts = [
        'status' => ReservationStatus::class,
        'check_in_time' => 'datetime',
        'check_out_time' => 'datetime',
        'actual_check_in' => 'datetime',
        'actual_check_out' => 'datetime',
    ];

    public function user()
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    public function slot()
    {
        return $this->belongsTo(ParkingSlot::class, 'slot_id');
    }
}
