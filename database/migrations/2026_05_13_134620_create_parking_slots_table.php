<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('parking_slots', function (Blueprint $table) {
            $table->id();
            $table->foreignId('area_id')->constrained('parking_areas')->cascadeOnDelete();
            $table->string('slot_code');
            $table->enum('vehicle_type', ['motor', 'mobil']);
            $table->string('status')->default('tersedia'); // Akan dicasting ke Enum
            $table->string('floor')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('parking_slots');
    }
};
