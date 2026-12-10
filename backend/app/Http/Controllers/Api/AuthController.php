<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\UserModel;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;

class AuthController extends Controller
{
    //Register
    public function register(Request $request)
    {
        $rules = [
            'name' => 'required',
            'username' => 'required',
            'email' => 'required|email|unique:users',
            'password' => 'required|min:4',
            'role_id' => 'required'
        ];

        $validator = Validator::make($request->all(), $rules);

        //Cek validasi
        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => 'Validation failed.',
                'data' => $validator->errors()
            ], 401);
        }

        $user = User::create([
            'name' => $request->name,
            'username' => $request->username,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'role_id' => $request->role_id
        ]);

        $token = $user->createToken('auth_token_portfolio')->plainTextToken;

        return response()->json([
            'status' => true,
            'message' => 'Registration successfull.',
            'token' => $token,
            'user' => $user
        ], 200);
    }

    public function login(Request $request)
    {
        $rules = [
            'login' => 'required',
            'password' => 'required'
        ];

        $validator = Validator::make($request->all(), $rules);

        //Cek validasi
        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => 'Login failed.',
                'data' => $validator->errors()
            ], 401);
        }

        // Tentukan apakah input adalah email atau username
        $fieldType = filter_var($request->login, FILTER_VALIDATE_EMAIL)
            ? 'email'
            : 'username';

        // Cek login
        if (!Auth::attempt([
            $fieldType => $request->login,
            'password' => $request->password
        ])) {

            return response()->json([
                'status' => false,
                'message' => 'Invalid email/username or password.'
            ], 401);
        }

        // Ambil data user
        $data = User::where($fieldType, $request->login)->first();

        return response()->json([
            'status' => true,
            'message' => 'Login process completed successfully.',
            'token' => $data->createToken('auth_token_portfolio')->plainTextToken,
            'user' => [
                'id' => $data->id,
                'name' => $data->name,
                'username' => $data->username,
                'foto' => $data->foto,
                'email' => $data->email,
                'nomor_telepon' => $data->nomor_telepon,
                'role_id' => $data->role_id
            ]
        ], 200);
    }

    //Profile
    public function profile(Request $request)
    {
        return response()->json([
            'status' => true,
            'message' => 'User data retrieved successfully.',
            'data' => $request->user()
        ]);
    }

    //Update Profile
    public function update(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required',
            'username' => 'required',
            'email' => 'required|email',
            'nomor_telepon' => 'nullable',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => 'Validasi gagal',
                'errors' => $validator->errors(),
            ], 422);
        }

        $user = $request->user();

        if (!$user) {
            return response()->json([
                'status' => false,
                'message' => 'User tidak ditemukan'
            ], 401);
        }

        $user->name = $request->name;
        $user->username = $request->username;
        $user->email = $request->email;
        $user->nomor_telepon = $request->nomor_telepon;

        $user->save();

        $user->tokens()->delete();

        return response()->json([
            'status' => true,
            'message' => 'Profil berhasil diperbarui. Silakan login kembali.',
        ]);
    }

    public function updatePassword(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'password_lama' => 'required',
            'password' => 'required|min:8|confirmed',
        ], [
            'password.confirmed' => 'Konfirmasi password tidak sesuai.',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => 'Validasi gagal',
                'errors' => $validator->errors(),
            ], 422);
        }

        $user = $request->user();

        if (!$user) {
            return response()->json([
                'status' => false,
                'message' => 'User tidak ditemukan'
            ], 401);
        }

        // Cek password lama
        if (!Hash::check($request->password_lama, $user->password)) {
            return response()->json([
                'status' => false,
                'message' => 'Password lama tidak sesuai'
            ], 422);
        }

        // Update password baru
        $user->password = Hash::make($request->password);
        $user->save();

        // Logout dari semua device
        $user->tokens()->delete();

        return response()->json([
            'status' => true,
            'message' => 'Password berhasil diubah. Silakan login kembali.',
        ]);
    }
}
