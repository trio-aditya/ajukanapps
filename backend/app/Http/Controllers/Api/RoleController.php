<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\RoleModel;
use Illuminate\Support\Facades\Validator;

class RoleController extends Controller
{
    public function index()
    {
        $data = RoleModel::orderBy('id_role', 'asc')->get();

        return response()->json([
            'status' => true,
            'message' => 'Data found.',
            'data' => $data
        ], 200);
    }

    //Tambah Data
    public function store(Request $request)
    {
        $data = new RoleModel();

        $rules = [
            'role' => 'required'
        ];

        $validator = Validator::make($request->all(), $rules);

        //Jika validasi gagal
        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => 'Unable to insert data.',
                'data' => $validator->errors()
            ], 401);
        }

        //Jika validasi berhasil
        $data->role = $request->role;

        $post = $data->save();

        return response()->json([
            'status' => true,
            'message' => 'Data inserted successfully.'
        ], 200);
    }

    //Menampilkan data berdasarkan id
    public function show(string $id)
    {
        $data = RoleModel::find($id);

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
        $data = RoleModel::find($id);

        //jika data tidak ditemukan
        if (empty($data)) {
            return response()->json([
                'status' => false,
                'message' => 'Data not found.',
            ], 404);
        }

        //jika data ditemukan
        $rules = [
            'role' => 'required'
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
        $data->role = $request->role;

        $post = $data->save();

        return response()->json([
            'status' => true,
            'message' => 'Data updated successfully.'
        ], 200);
    }

    //Delete Data
    public function destroy(string $id)
    {
        $data = RoleModel::find($id);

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
