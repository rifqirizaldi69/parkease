<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\ParkingArea;
use App\Models\ParkingSlot;
use App\Models\Reservation;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Carbon\Carbon;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Create Super Admin
        User::create([
            'name' => 'Super Admin',
            'email' => 'admin@parkease.com',
            'password' => Hash::make('password'),
            'role' => 'admin',
        ]);

        // 2. Create 3 Petugas
        for ($i = 1; $i <= 3; $i++) {
            User::create([
                'name' => 'Petugas ' . $i,
                'email' => 'petugas' . $i . '@parkease.com',
                'password' => Hash::make('password'),
                'role' => 'petugas',
            ]);
        }

        // 3. Create 10 Users
        $users = [];
        for ($i = 1; $i <= 10; $i++) {
            $users[] = User::create([
                'name' => 'User Driver ' . $i,
                'email' => 'user' . $i . '@parkease.com',
                'password' => Hash::make('password'),
                'role' => 'user',
                'no_kendaraan' => 'R ' . rand(1000, 9999) . ' AB',
            ]);
        }

        // 4. Create 3 Parking Areas
        $areas = [
            [
                'name' => 'Stasiun Purwokerto',
                'location' => 'Purwokerto Barat',
                'address' => 'Jl. Stasiun Purwokerto, Kober',
                'total_slots' => 20,
            ],
            [
                'name' => 'Moro Grosir & Retail',
                'location' => 'Purwokerto Timur',
                'address' => 'Jl. Perintis Kemerdekaan',
                'total_slots' => 20,
            ],
            [
                'name' => 'Rita Supermall',
                'location' => 'Purwokerto Selatan',
                'address' => 'Jl. Jend. Sudirman',
                'total_slots' => 20,
            ]
        ];

        $createdAreas = [];
        foreach ($areas as $areaData) {
            $area = ParkingArea::create($areaData);
            $createdAreas[] = $area;

            // Create 20 Slots per Area (15 mobil, 5 motor)
            for ($s = 1; $s <= 20; $s++) {
                $type = $s <= 15 ? 'mobil' : 'motor';
                $prefix = $type == 'mobil' ? 'MBL-' : 'MTR-';
                ParkingSlot::create([
                    'area_id' => $area->id,
                    'slot_code' => $prefix . str_pad($s, 3, '0', STR_PAD_LEFT),
                    'vehicle_type' => $type,
                    'status' => 'tersedia',
                    'floor' => 'Lantai 1'
                ]);
            }
        }

        // 5. Create 30 Dummy Reservations
        $slots = ParkingSlot::all();
        $statuses = ['pending', 'confirmed', 'active', 'completed', 'cancelled'];

        for ($r = 1; $r <= 30; $r++) {
            $user = $users[array_rand($users)];
            $slot = $slots->random();
            $status = $statuses[array_rand($statuses)];

            $checkIn = Carbon::now()->addHours(rand(-24, 24));
            $checkOut = (clone $checkIn)->addHours(rand(1, 5));

            Reservation::create([
                'user_id' => $user->id,
                'slot_id' => $slot->id,
                'booking_code' => 'BKG-' . strtoupper(Str::random(6)),
                'plate_number' => $user->no_kendaraan ?? 'R 1234 XY',
                'vehicle_type' => $slot->vehicle_type,
                'check_in_time' => $checkIn,
                'check_out_time' => $checkOut,
                'actual_check_in' => in_array($status, ['active', 'completed']) ? $checkIn : null,
                'actual_check_out' => $status === 'completed' ? $checkOut : null,
                'status' => $status,
                'total_cost' => $status === 'completed' ? (($slot->vehicle_type === 'mobil' ? 5000 : 3000) * $checkIn->diffInHours($checkOut)) : null,
            ]);
        }
    }
}
