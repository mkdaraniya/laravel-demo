<?php

namespace App\Http\Controllers;

use App\Http\Requests\RegisterRequest;
use Exception;
use Illuminate\Support\Facades\Log;

class AuthController extends Controller
{
    public function register(RegisterRequest $request)
    {
        $success = 'error';
        try {
            $data = $request->all();

            $user = new \App\Models\User();
            $user->username = $data['username'];
            $user->email = $data['email'];
            $user->password = bcrypt($data['password']);
            $user->save();

            $success = 'success';
            $message = 'Registration successful. You can now log in.';
        } catch (Exception $e) {
            Log::info($e->getMessage());
            $message = 'Registration failed. Please try again later.';
        }

        return redirect()->back()->with($success, $message);
    }
}
