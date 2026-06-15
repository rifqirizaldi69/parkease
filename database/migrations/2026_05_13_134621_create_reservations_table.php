<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('reservations', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('slot_id')->constrained('parking_slots')->cascadeOnDelete();
            $table->string('booking_code')->unique();
            $table->string('plate_number', 15);
            $table->enum('vehicle_type', ['motor', 'mobil']);
            $table->dateTime('check_in_time');
            $table->dateTime('check_out_time');
            $table->dateTime('actual_check_in')->nullable();
            $table->dateTime('actual_check_out')->nullable();
            $table->string('status')->default('pending'); // Dicasting ke Enum
            $table->integer('total_cost')->nullable();
            $table->string('qr_code_path')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('reservations');
    }
};
