<?php

namespace App\Http\Middleware;

use App\Models\User;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Symfony\Component\HttpFoundation\Response;

class BankLampungBasicAuth
{
    public function handle(Request $request, Closure $next): Response
    {
        $username = $request->getUser();
        $password = $request->getPassword();

        // Basic Auth tidak dikirim
        if (!$username || !$password) {
            return response()->json([
                'code' => '03',
                'data' => null,
                'description' => 'Unauthorized'
            ], 401)->header(
                'WWW-Authenticate',
                'Basic realm="RelatePay API"'
            );
        }

        // Cari user berdasarkan username
        $user = User::where('username', $username)
            ->where('status', 'active')
            ->where('role_id', 6)
            ->first();

        // Username tidak ditemukan
        if (!$user) {
            return response()->json([
                'code' => '03',
                'data' => null,
                'description' => 'Invalid credentials'
            ], 401);
        }

        // Cek password
        if (!Hash::check($password, $user->password)) {
            return response()->json([
                'code' => '03',
                'data' => null,
                'description' => 'Invalid credentials'
            ], 401);
        }

        // Simpan user yang sudah terautentikasi
        $request->attributes->set('api_user', $user);

        return $next($request);
    }
}
