<?php

use App\Http\Controllers\ProfileController;
use App\Http\Controllers\Admin\DashboardController as AdminDashboard;
use App\Http\Controllers\Admin\ParkingAreaController;
use App\Http\Controllers\Admin\ActivityLogController;
use App\Http\Controllers\Admin\UserController;
use App\Http\Controllers\Admin\ParkingSlotController;
use App\Http\Controllers\User\BookingController;
use App\Http\Controllers\Petugas\DashboardController as PetugasDashboard;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

// Group Route untuk Super Admin
Route::middleware(['auth', 'role.admin'])->prefix('admin')->name('admin.')->group(function () {
    Route::get('/dashboard', [AdminDashboard::class, 'index'])->name('dashboard');
    Route::resource('areas', ParkingAreaController::class);
    Route::get('/logs', [ActivityLogController::class, 'index'])->name('logs.index');

    // Rute Baru untuk Manajemen User dan Slot
    Route::resource('users', UserController::class);
    Route::resource('slots', ParkingSlotController::class)->only(['index', 'edit', 'update']); // Create & Delete ditangani otomatis oleh Area
});

// Group Route untuk Petugas
Route::middleware(['auth', 'role.petugas'])->prefix('petugas')->name('petugas.')->group(function () {
    Route::get('/dashboard', [PetugasDashboard::class, 'index'])->name('dashboard');
    Route::get('/area/{id}/monitor', [PetugasDashboard::class, 'monitor'])->name('monitor');
    Route::post('/scan/process', [PetugasDashboard::class, 'scanProcess'])->name('scan.process');
    Route::get('/area/{id}/api-slots', [PetugasDashboard::class, 'apiSlots'])->name('api.slots');
});

// Group Route untuk User/Driver
Route::middleware(['auth', 'role.user'])->prefix('user')->name('user.')->group(function () {
    Route::get('/dashboard', [BookingController::class, 'index'])->name('dashboard');
    Route::get('/area/{id}/slots', [BookingController::class, 'slots'])->name('booking.slots');
    Route::post('/booking/store', [BookingController::class, 'store'])->name('booking.store');
    Route::get('/ticket/{id}', [BookingController::class, 'ticket'])->name('booking.ticket');
    // Tambahkan 3 baris ini di dalam group route 'user'
    Route::get('/history', [BookingController::class, 'history'])->name('booking.history');
    Route::get('/ticket/{id}/download', [BookingController::class, 'downloadQr'])->name('booking.download');
    Route::put('/booking/{id}/cancel', [BookingController::class, 'cancel'])->name('booking.cancel');
});

// Route bawaan Breeze untuk Profile (Bisa diakses semua role yang login)
Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::put('/profile/password', [ProfileController::class, 'updatePassword'])->name('profile.password');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__.'/auth.php';
