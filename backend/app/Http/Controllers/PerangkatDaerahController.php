<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\PerangkatDaerahModel;

class PerangkatDaerahController extends Controller
{
    public function index()
    {
        $data = [
            'title' => 'Perangkat Daerah | AjukanApps',
            'perangkat_daerah' => PerangkatDaerahModel::orderBy('id_perangkat_daerah', 'asc')->get()
        ];

        return view('data_master.perangkat_daerah', $data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'nama_perangkat_daerah' => 'required',
            'kode_perangkat_daerah' => 'required',
            'jenis_perangkat_daerah' => 'required',
        ]);

        PerangkatDaerahModel::create($request->all());

        return redirect('/perangkat_daerah')->with('flashdata', 'added.');
    }

    //Update data
    public function update(Request $request, String $id)
    {
        $opd = PerangkatDaerahModel::findOrFail($id);

        $request->validate([
            'nama_perangkat_daerah' => 'required',
            'jenis_perangkat_daerah' => 'required',
        ]);

        $opd->update([
            'nama_perangkat_daerah' => $request->nama_perangkat_daerah,
            'jenis_perangkat_daerah' => $request->jenis_perangkat_daerah,
        ]);

        return redirect(('/perangkat_daerah'))->with('flashdata', 'updated.');
    }

    //Hapus data
    public function destroy(String $id)
    {
        PerangkatDaerahModel::destroy($id);

        return redirect('/perangkat_daerah')->with('flashdata', 'deleted.');
    }
}
