<?php

namespace App\Http\Controllers;

// use App\Models\HasilPemeriksaanModel;
// use App\Models\ItemPemeriksaanModel;

use App\Models\AlatBeratModel;
use App\Models\PermintaanModel;
use App\Models\RealisasiModel;
use App\Models\TargetModel;
use App\Models\TransactionsModel;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Carbon\Carbon;

class HomeController extends Controller
{
    public function index()
    {

        $user = Auth::user();

        $id = $user->id;
        $opd_id = $user->opd_id;
        $role_id = $user->role_id;

        $hariIni = Carbon::today();
        $bulanIni = Carbon::now()->month;
        $tahunIni = Carbon::now()->year;

        $target_2026 = 500000000;

        // Data dashboard Admin
        $data = [
            'title' => 'Dashboard | AjukanApps',
            'jumlah_users' => User::count(),
            'jumlah_permintaan' => PermintaanModel::count(),
            'jumlah_diajukan' => PermintaanModel::where('status_id', '1')->count(),
            'jumlah_diverifikasi' => PermintaanModel::where('status_id', '2')->count(),
            'jumlah_disetujui' => PermintaanModel::where('status_id', '3')->count(),
            'jumlah_dikerjakan' => PermintaanModel::where('status_id', '4')->count(),
            'jumlah_selesai' => PermintaanModel::where('status_id', '5')->count(),
            'jumlah_ditolak' => PermintaanModel::where('status_id', '6')->count(),

            'permintaan_terakhir' => PermintaanModel::orderBy('id_permintaan', 'desc')->limit(10)->get(),
            'role_id' => $role_id
        ];

        return view('home', $data);
    }
}
