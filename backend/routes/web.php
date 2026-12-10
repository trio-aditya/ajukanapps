<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\PerangkatDaerahController;
use App\Http\Controllers\PermintaanController;
use App\Http\Controllers\RoleController;
use App\Http\Controllers\StatusController;
use Illuminate\Support\Facades\Route;


Route::get('/auth', [AuthController::class, 'index'])->name('login');
Route::post('/auth', [AuthController::class, 'authenticate']);

Route::middleware('auth')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);

    Route::get('/', [HomeController::class, 'index']);
    Route::resource('/role', RoleController::class);
    Route::resource('/perangkat_daerah', PerangkatDaerahController::class);
    Route::resource('/status', StatusController::class);

    Route::put('/permintaan/verifikasi/{id}', [PermintaanController::class, 'verifikasi'])
        ->name('permintaan.verifikasi'); //Verifikasi oleh admin
    Route::put('/permintaan/dikerjakan/{id}', [PermintaanController::class, 'dikerjakan'])
        ->name('permintaan.dikerjakan'); //Dikerjakan dan diselesaikan oleh developer
    Route::resource('/permintaan', PermintaanController::class);
});
