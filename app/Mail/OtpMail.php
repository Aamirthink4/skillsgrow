<?php
namespace App\Mail;

use Illuminate\Mail\Mailable;

class OtpMail extends Mailable
{
    public $otp;
    public $name;

    public function __construct($otp,$name)
    {
        $this->otp  = $otp;
        $this->name = $name;
    }

    public function build()
    {
        return $this->subject('Your OTP Verification Code')
                    ->view('emails.otp');
    }
}
