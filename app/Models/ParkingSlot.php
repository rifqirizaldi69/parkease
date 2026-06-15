<?php

namespace App\Models;

use App\Enums\SlotStatus;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ParkingSlot extends Model
{
    use HasFactory;

    protected $fillable = [
        'area_id', 'slot_code', 'vehicle_type', 'status', 'floor'
    ];

    protected $casts = [
        'status' => SlotStatus::class,
    ];

    public function area()
    {
        return $this->belongsTo(ParkingArea::class, 'area_id');
    }

    public function reservations()
    {
        return $this->hasMany(Reservation::class, 'slot_id');
    }
}
