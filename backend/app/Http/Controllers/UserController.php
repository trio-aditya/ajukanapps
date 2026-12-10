<?php

namespace App\Http\Controllers;

use App\Models\PerangkatDaerahModel;
use Illuminate\Http\Request;
use App\Models\User;
use App\Models\RoleModel;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{
    public function index()
    {
        $data = [
            'title' => 'Users | AjukanApps',
            'users' => User::with('role', 'opd')->orderBy('id', 'asc')->get(),
            'role' => RoleModel::orderBy('id_role', 'asc')->get(),
            'opd' => PerangkatDaerahModel::orderBy('id_perangkat_daerah', 'asc')->get()
        ];

        return view('data_master.users', $data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'name'             => 'required|max:255',
            'email'            => 'required|email|unique:users,email',
            'nomor_telepon'    => 'nullable|max:20',
            'username'         => 'required|min:4|unique:users,username',
            'password'         => 'required|min:6',
            'role_id'          => 'required'
        ]);

        User::create($request->all());

        return redirect('/users')->with('flashdata', 'added.');
    }

    //Update data
    public function update(Request $request, String $id)
    {
        $users = User::findOrFail($id);

        $request->validate([
            'name' => 'required|max:255',
            'email' => 'required|email|unique:users,email,' . $id,
            'nomor_telepon' => 'nullable|max:20',
            'username' => 'required|min:4|unique:users,username,' . $id,
            'role_id' => 'required',
        ]);

        $data = [
            'name' => $request->name,
            'email' => $request->email,
            'nomor_telepon' => $request->nomor_telepon,
            'username' => $request->username,
            'role_id' => $request->role_id,
        ];

        // Jika password diisi, update password
        if ($request->filled('password')) {
            $data['password'] = Hash::make($request->password);
        }

        $users->update($data);

        return redirect(('/users'))->with('flashdata', 'updated.');
    }

    //Hapus data
    public function destroy(String $id)
    {
        User::destroy($id);

        return redirect('/users')->with('flashdata', 'deleted.');
    }
}
