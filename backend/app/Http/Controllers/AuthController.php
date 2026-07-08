<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    public function login(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required',
        ]);

        $user = User::where('email', $request->email)->first();

        if (! $user || ! Hash::check($request->password, $user->password)) {
            // Auto create for demo purposes if not exist
            if (!$user) {
                $role = str_contains($request->email, 'admin') ? 'admin' : 'pengunjung';
                $user = User::create([
                    'name' => explode('@', $request->email)[0],
                    'email' => $request->email,
                    'password' => Hash::make($request->password),
                    'role' => $role,
                ]);
            } else {
                return response()->json([
                    'status' => 'error',
                    'message' => 'Password incorrect.'
                ], 401);
            }
        }

        return response()->json([
            'status' => 'success',
            'data' => [
                'user' => $user,
                'token' => $user->createToken('auth_token')->plainTextToken
            ]
        ]);
    }

    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'status' => 'success',
            'message' => 'Logged out successfully'
        ]);
    }

    public function me(Request $request)
    {
        return response()->json([
            'status' => 'success',
            'data' => $request->user()
        ]);
    }
}
