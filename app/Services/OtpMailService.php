<?php
namespace App\Services;

use App\Mail\HireOtpMail;
use Illuminate\Support\Facades\Mail;

class OtpMailService
{
    public function sendHireOtp(string $email, int $otp): void
    {
        Mail::to($email)->send(new HireOtpMail($otp));
    }
}
