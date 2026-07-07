<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class ContactMail extends Mailable
{
    use Queueable, SerializesModels;

    /**
     * Create a new message instance.
     */
    public $name, $email, $phone, $course, $messageText;

    public function __construct($name, $email, $phone, $messageText, $course)
    {
        $this->name        = $name;
        $this->email       = $email;
        $this->phone       = $phone;
		$this->course       = $course;
        $this->messageText = $messageText;
    }

    public function build()
    {
        return $this->subject('New Contact Form Submission Received - Skills Grow')
                    ->view('emails.contact');
    }
}
