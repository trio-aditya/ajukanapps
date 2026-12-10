<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\PermintaanModel;
use App\Models\StatusModel;
use App\Models\User;

class PermintaanController extends Controller
{
    public function index()
    {

        $user = auth()->user();
        $query = PermintaanModel::with('status');

        if ($user->role_id == 3) {
            $query->where('pemohon_id', $user->id);
        } elseif ($user->role_id == 4) {
            $query->where('developer_id', $user->id);
        }

        $data = [
            'title' => 'Permintaan | AjukanApps',
            'status' => StatusModel::whereIn('id_status', [3, 4, 5, 6])
                ->orderBy('id_status', 'asc')
                ->get(),
            'developer' => User::where('role_id', '4')->orderBy('id', 'asc')
                ->get(),
            'permintaan' => $query->orderBy('id_permintaan', 'asc')->get(),
        ];

        return view('permintaan.index', $data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'judul' => 'required',
        ]);

        // Nomor Permintaan
        $date = now()->format('Ymd');

        $transaksiTerakhir = PermintaanModel::orderBy('id_permintaan', 'desc')->first();

        $number = $transaksiTerakhir
            ? ((int) substr($transaksiTerakhir->nomor, -4)) + 1
            : 1;

        $kodePermintaan = 'TR-' . $date . '-' .
            str_pad($number, 4, '0', STR_PAD_LEFT);

        PermintaanModel::create([
            'nomor' => $kodePermintaan,
            'judul' => $request->judul,
            'jenis' => $request->jenis,
            'target_tanggal' => $request->target_tanggal,
            'deskripsi' => $request->deskripsi,
            'pemohon_id' => $request->pemohon_id,
            'status_id' => 1,
        ]);

        return redirect('/permintaan')->with('flashdata', 'added.');
    }

    //Update data
    public function update(Request $request, String $id)
    {
        $permintaan = PermintaanModel::findOrFail($id);

        $request->validate([
            'nomor' => 'required',
            'judul' => 'required',
        ]);

        $permintaan->update([
            'nomor' => $request->nomor,
            'judul' => $request->judul,
            'jenis' => $request->judul,
            'deskripsi' => $request->deskripsi,
            'target_tanggal' => $request->target_tanggal,
            'prioritas' => $request->prioritas,
            'status_id' => $request->status_id,
            'pemohon_id' => $request->pemohon_id,
        ]);

        return redirect(('/permintaan'))->with('flashdata', 'updated.');
    }

    //Verifikasi data
    public function verifikasi(Request $request, String $id)
    {
        $permintaan = PermintaanModel::findOrFail($id);

        $permintaan->update([
            'status_id' => $request->status_id,
            'developer_id' => $request->developer_id,
            'prioritas' => $request->prioritas,
            'catatan' => $request->catatan,
        ]);

        return redirect(('/permintaan'))->with('flashdata', 'updated.');
    }

    //Dikerjakan dan diselesaikan
    public function dikerjakan(Request $request, String $id)
    {
        $permintaan = PermintaanModel::findOrFail($id);

        $permintaan->update([
            'status_id' => $request->status_id,
        ]);

        return redirect(('/permintaan'))->with('flashdata', 'updated.');
    }

    //Hapus data
    public function destroy(String $id)
    {
        PermintaanModel::destroy($id);

        return redirect('/permintaan')->with('flashdata', 'deleted.');
    }
}
