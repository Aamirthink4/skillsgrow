<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class EnrollNowMail extends Mailable
{
    use Queueable, SerializesModels;

    /**
     * Create a new message instance.
     */
    public $data;
    public $pdf;

    public function __construct($data, $pdf)
    {
        $this->data = $data;
        $this->pdf = $pdf;
    }

    public function build()
    {
         return $this->subject('Student Registration Form Submitted Successfully - Skills Grow')
            ->markdown('emails.enrollnow')
            ->with('details', $this->data)
            ->attachData($this->pdf->output(), 'Form.pdf', [
                'mime' => 'application/pdf',
            ]);
    }

    
  
}
