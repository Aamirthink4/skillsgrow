<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\JobApplication;
use App\Models\State;
use App\Models\District;
use Illuminate\Support\Facades\Validator;
use App\Mail\OtpMail;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Log;
use Carbon\Carbon;

class JobApplicationController extends Controller
{
    public function sendOtp(Request $request)
    {
        $request->validate([
            'name' => 'required',
            'phone' => 'required|digits:10',
            'email' => 'required|email',
            'state_id' => 'required|exists:states,id',
            'district' => 'required|string',
            'apply_for' => 'required',
            'experience' => 'required',
            'last_salary' => 'nullable|numeric|min:0',
            'expected_salary' => 'nullable|numeric|min:0',
        ]);

        $otp = rand(100000, 999999);

        $state = State::findOrFail($request->state_id);

        JobApplication::updateOrCreate(
            ['phone' => $request->phone],
            [
                'name' => $request->name,
                'email' => $request->email,
                'state' => $state->name,
                'district' => $request->district,
                'apply_for' => $request->apply_for,
                'experience' => $request->experience,
                'last_salary' => $request->last_salary,
                'expected_salary' => $request->expected_salary,
                'otp' => $otp,
                'otp_verified' => false,
                'otp_sent_at' => now(),
                'otp_attempts' => 0
            ]
        );

        logger("OTP: {$otp}");
        Mail::to($request->email)->send(new OtpMail($otp, $request->name));

        return response()->json([
            'status' => true,
            'message' => 'OTP sent to your email'
        ]);
    }


    public function verifyOtp(Request $request)
    {
        Log::info('verifyOtp called', $request->all());

        $application = JobApplication::where('phone', $request->phone)
            ->whereNotNull('otp')
            ->orderBy('otp_sent_at', 'desc')
            ->first();

        if (!$application) {
            return response()->json([
                'status' => false,
                'message' => 'OTP not found or already used'
            ]);
        }

        if ((string)$application->otp !== (string)$request->otp) {
            return response()->json([
                'status' => false,
                'message' => 'Invalid OTP'
            ]);
        }

        if ($application->otp_sent_at->diffInMinutes(now()) > 5) {
            return response()->json([
                'status' => false,
                'message' => 'OTP expired'
            ]);
        }

        $application->update([
            'otp_verified' => true,
            'otp' => null,
            'otp_sent_at' => null
        ]);

        return response()->json([
            'status' => true,
            'message' => 'OTP verified successfully'
        ]);
    }





    public function resendOtp(Request $request)
    {
        $application = JobApplication::where('phone', $request->phone)->orderBy('otp_sent_at', 'desc')
            ->first();

        if (!$application) {
            return response()->json([
                'status' => false,
                'message' => 'Invalid request'
            ]);
        }

        if ($application->otp_sent_at) {

            $secondsPassed = Carbon::parse($application->otp_sent_at)
                ->diffInSeconds(now());

            if ($secondsPassed < 60) {
                return response()->json([
                    'status' => false,
                    'message' => 'Please wait ' . (60 - $secondsPassed) . ' seconds'
                ]);
            }
        }

        $otp = rand(100000, 999999);

        $application->update([
            'otp' => $otp,
            'otp_sent_at' => now(),
            'otp_attempts' => 0
        ]);

        Mail::to($application->email)->send(new OtpMail($otp, $application->name));

        return response()->json([
            'status' => true,
            'message' => 'OTP resent successfully'
        ]);
    }




    public function submitApplication(Request $request)
    {
        // ✅ DEBUG (sirf test ke time)
        // dd($request->all());

        $application = JobApplication::where('phone', $request->phone)
            ->where('otp_verified', true)
            ->first();

        if (!$application) {
            return response()->json([
                'status' => false,
                'message' => 'OTP not verified'
            ]);
        }

        $request->validate([
            'resume' => 'required|mimes:pdf,doc,docx|max:2048',
            'voice'  => 'nullable|mimes:mp3,wav,m4a|max:5120',
        ]);

        // ✅ Resume upload
        if ($request->hasFile('resume')) {
            $application->resume = $request->file('resume')
                ->store('job_applications/resumes', 'public');
        }

        // ✅ Voice upload (optional)
        if ($request->hasFile('voice')) {
            $application->voice = $request->file('voice')
                ->store('job_applications/voices', 'public');
        }

        $application->save();

        return response()->json([
            'status' => true,
            'message' => 'Your resume has been submitted successfully. Our HR team will contact you soon.'
        ]);
    }
}
