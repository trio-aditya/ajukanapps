<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\PermintaanModel;
use Illuminate\Support\Facades\Validator;

class PermintaanController extends Controller
{
    public function index()
    {

        $user = auth()->user();
        $query = PermintaanModel::query()
            ->select([
                'id_permintaan',
                'pemohon_id',
                'developer_id',
                'status_id',
                'judul',
                'target_tanggal',
                'deskripsi',
                'prioritas',
                'catatan',
                'created_at',
                'updated_at',
            ])
            ->with([
                'status:id_status,nama_status',
                'pemohon:id,name',
                'developer:id,name',
            ]);

        if ($user->role_id == 3) {
            $query->where('pemohon_id', $user->id);
        } elseif ($user->role_id == 4) {
            $query->where('developer_id', $user->id);
        }

        $data = $query->orderBy('id_permintaan', 'asc')->get();

        return response()->json([
            'status' => true,
            'message' => 'Data found.',
            'data' => $data
        ], 200);
    }

    //Tambah Data
    public function store(Request $request)
    {
        $data = new PermintaanModel();

        // Nomor Permintaan
        $date = now()->format('Ymd');

        $transaksiTerakhir = PermintaanModel::orderBy('id_permintaan', 'desc')->first();

        $number = $transaksiTerakhir
            ? ((int) substr($transaksiTerakhir->nomor, -4)) + 1
            : 1;

        $kodePermintaan = 'TR-' . $date . '-' .
            str_pad($number, 4, '0', STR_PAD_LEFT);

        //Jika validasi berhasil
        $data->nomor = $kodePermintaan;
        $data->judul = $request->judul;
        $data->target_tanggal = $request->target_tanggal;
        $data->deskripsi = $request->deskripsi;
        $data->pemohon_id = $request->pemohon_id;
        $data->status_id = 1;

        $post = $data->save();

        return response()->json([
            'status' => true,
            'message' => 'Data inserted successfully.'
        ], 200);
    }

    //Menampilkan data berdasarkan id
    public function show(string $id)
    {
        $data = PermintaanModel::find($id);

        if ($data) {
            return response()->json([
                'status' => true,
                'message' => 'Data found.',
                'data' => $data
            ], 200);
        } else {
            return response()->json([
                'status' => true,
                'message' => 'Data not found.'
            ]);
        }
    }

    //Update data
    public function update(Request $request, string $id)
    {
        $data = PermintaanModel::find($id);

        //jika data tidak ditemukan
        if (empty($data)) {
            return response()->json([
                'status' => false,
                'message' => 'Data not found.',
            ], 404);
        }

        //jika data ditemukan
        $rules = [
            'nomor' => 'required',
            'judul' => 'required',
        ];

        $validator = Validator::make($request->all(), $rules);

        //jika validasi gagal
        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => 'Failed to update data.',
                'data' => $validator->errors()
            ], 401);
        }

        //jika validasi berhasil
        $data->nomor = $request->nomor;
        $data->judul = $request->judul;
        $data->deskripsi = $request->deskripsi;
        $data->target_tanggal = $request->target_tanggal;
        $data->prioritas = $request->prioritas;
        $data->status_id = $request->status_id;
        $data->pemohon_id = $request->pemohon_id;

        $post = $data->save();

        return response()->json([
            'status' => true,
            'message' => 'Data updated successfully.'
        ], 200);
    }

    //Delete Data
    public function destroy(string $id)
    {
        $data = PermintaanModel::find($id);

        //jika data tidak ditemukan
        if (empty($data)) {
            return response()->json([
                'status' => false,
                'message' => 'Data not found.'
            ], 404);
        }

        $post = $data->delete();

        return response()->json([
            'status' => true,
            'message' => 'Data deleted successfully.'
        ], 200);
    }
}
