<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;
use App\Models\EnrollNow;

class ThankyouMail extends Mailable
{
    use Queueable, SerializesModels;

    public $enroll;
    protected $pdfPath;

    public function __construct(EnrollNow $enroll, $pdfPath)
    {
        $this->enroll = $enroll;
        $this->pdfPath = $pdfPath;
    }

    public function build()
    {
        return $this
            ->subject('Your Course Access Details')
            ->view('emails.thankyou')
            ->attach($this->pdfPath, [
                'as' => 'Payment_Receipt.pdf',
                'mime' => 'application/pdf',
            ]);
    }
}
