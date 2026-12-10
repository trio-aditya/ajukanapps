<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\RoleModel;

class RoleController extends Controller
{
    public function index()
    {
        $data = [
            'title' => 'Role Users | AjukanApps',
            'role' => RoleModel::orderBy('id_role', 'asc')->get()
        ];

        return view('data_master.role', $data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'role' => 'required'
        ]);

        RoleModel::create($request->all());

        return redirect('/role')->with('flashdata', 'added.');
    }

    //Update data
    public function update(Request $request, String $id)
    {
        $role = RoleModel::findOrFail($id);

        $request->validate([
            'role' => 'required'
        ]);

        $role->update([
            'role' => $request->role,
        ]);

        return redirect(('/role'))->with('flashdata', 'updated.');
    }

    //Hapus data
    public function destroy(String $id)
    {
        RoleModel::destroy($id);

        return redirect('/role')->with('flashdata', 'deleted.');
    }
}
