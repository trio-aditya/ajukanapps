<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\StatusModel;

class StatusController extends Controller
{
    public function index()
    {
        $data = [
            'title' => 'Status | AjukanApps',
            'status' => StatusModel::orderBy('id_status', 'asc')->get()
        ];

        return view('data_master.status', $data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'nama_status' => 'required'
        ]);

        StatusModel::create($request->all());

        return redirect('/status')->with('flashdata', 'added.');
    }

    //Update data
    public function update(Request $request, String $id)
    {
        $status = StatusModel::findOrFail($id);

        $request->validate([
            'nama_status' => 'required'
        ]);

        $status->update([
            'nama_status' => $request->nama_status,
        ]);

        return redirect(('/status'))->with('flashdata', 'updated.');
    }

    //Hapus data
    public function destroy(String $id)
    {
        StatusModel::destroy($id);

        return redirect('/status')->with('flashdata', 'deleted.');
    }
}
