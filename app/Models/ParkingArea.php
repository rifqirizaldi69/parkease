<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ParkingArea extends Model
{
    use HasFactory;

    protected $fillable = [
        'name', 'location', 'address', 'total_slots',
        'price_per_hour_motor', 'price_per_hour_mobil', 'status', 'image'
    ];

    public function slots()
    {
        return $this->hasMany(ParkingSlot::class, 'area_id');
    }
}
