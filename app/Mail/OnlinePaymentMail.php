<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class OnlinePaymentMail extends Mailable
{
    use Queueable, SerializesModels;

    /**
     * Create a new message instance.
     */
     public $name, $email, $phone, $course, $amount, $messageText;
     protected $pdfPath;

    public function __construct($name, $email, $phone, $course, $amount, $messageText, $pdfPath)
    {
        $this->name        = $name;
        $this->email       = $email;
        $this->phone       = $phone;
        $this->course       = $course;
        $this->amount       = $amount;
        $this->messageText = $messageText;
        $this->pdfPath = $pdfPath;

    }

    public function build()
    {
        return $this->subject('Payment Receipt - SkillsGrow')
                    ->view('emails.online-payment')
                    ->attach($this->pdfPath, [
                'as' => 'Payment_Receipt.pdf',
                'mime' => 'application/pdf',
            ]);
    }
}
