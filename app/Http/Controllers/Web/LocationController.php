<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HireStaffRequest;
use App\Models\State;
use App\Models\District;
use App\Mail\OtpMail;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Log;
use Carbon\Carbon;

class LocationController extends Controller
{
    public function getDistricts($stateId)
    {
        return response()->json(
            District::where('state_id', $stateId)->get()
        );
    }

    public function store(Request $request)
    {
        $request->validate([
            'company_name'   => 'required|string|max:255',
            'contact_person' => 'required|string|max:255',
            'mobile'         => 'required|digits:10',
            'email'          => 'required|email',
            'address'        => 'required|string|max:500',
            'state_id'       => 'required|exists:states,id',
            'district'       => 'required|string',
            'hiring_for'     => 'required|string',
            'experience'     => 'required|string',
            'openings'       => 'nullable|integer',
        ]);

        $otp = rand(100000, 999999);

        $state = State::findOrFail($request->state_id);

        HireStaffRequest::create([
            'company_name'   => $request->company_name,
            'contact_person' => $request->contact_person,
            'mobile'         => $request->mobile,
            'email'          => $request->email,
            'address'        => $request->address,
            'message'        => $request->message,
            'state'          => $state->name,
            'district'       => $request->district,
            'hiring_for'     => $request->hiring_for,
            'experience'     => $request->experience,
            'openings'       => $request->openings,
            'otp' => $otp,
            'otp_verified' => false,
            'otp_sent_at' => now(),
            'otp_attempts' => 0
        ]);

        Mail::to($request->email)->send(new OtpMail($otp, $request->name));

        return response()->json([
            'status' => true,
            'message' => 'OTP sent to your email',
            'email' => $request->email,
        ]);

        // return response()->json([
        //     'status'  => true,
        //     'message' => 'Your hiring request has been submitted successfully!'
        // ]);
    }

    public function verifyOtp(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'otp'   => 'required|digits:6',
        ]);

        $record = HireStaffRequest::where('email', $request->email)
            ->where('otp', $request->otp)
            ->latest('otp_sent_at')
            ->first();

        if (!$record) {
            return response()->json([
                'status' => false,
                'message' => 'Invalid OTP'
            ]);
        }

        if (Carbon::parse($record->otp_sent_at)->addMinute()->isPast()) {
            return response()->json([
                'status' => false,
                'message' => 'OTP expired'
            ]);
        }

        $record->update([
            'otp_verified' => true,
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Thank you! Your staffing request has been successfully submitted. We will contact you soon.'
        ]);
    }


   public function resendOtp(Request $request)
{
    $request->validate([
        'email' => 'required|email',
    ]);

    // Latest OTP record for this email
    $record = HireStaffRequest::where('email', $request->email)
        ->latest('otp_sent_at')
        ->first();

    if (!$record) {
        return response()->json([
            'status' => false,
            'message' => 'Record not found'
        ]);
    }

    // Block resend if OTP still valid (1 minute)
    if ($record->otp_sent_at && Carbon::parse($record->otp_sent_at)->addMinute()->isFuture()) {
        return response()->json([
            'status' => false,
            'message' => 'Please wait before requesting a new OTP'
        ]);
    }

    // Generate new OTP
    $otp = rand(100000, 999999);

    // Update record with new OTP
    $record->update([
        'otp' => $otp,
        'otp_sent_at' => now(),
        'otp_verified' => false
    ]);

    // Send OTP email with name
    Mail::to($record->email)->send(new OtpMail($otp, $record->contact_person));

    return response()->json([
        'status' => true,
        'message' => 'OTP resent successfully'
    ]);
}

}
