<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\User;

class AuthController extends Controller
{
    //Menampilkan halaman login
    public function index()
    {
        $data = [
            'title' => 'Ajukanapps'
        ];

        return view('auth.login', $data);
    }

    //Proses login
    public function authenticate(Request $request)
    {

        $request->validate([
            'login' => 'required',
            'password' => 'required'
        ]);

        // Tentukan apakah input berupa email atau username
        $field = filter_var($request->login, FILTER_VALIDATE_EMAIL)
            ? 'email'
            : 'username';

        if (!Auth::attempt([
            $field => $request->login,
            'password' => $request->password
        ])) {

            return back()->with('error', 'Email/Username atau password salah');
        }

        $request->session()->regenerate();
        return redirect()->intended('/');
    }

    //Logout
    public function logout(Request $request)
    {
        Auth::logout();

        //Menghapus session
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect('/');
    }
}
