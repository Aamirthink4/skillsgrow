<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\WebinarRegistration;
use App\Mail\WebinarConfirmationMail;
use Illuminate\Support\Facades\Mail;

class WebinarController extends Controller
{
    public function index()
    {
        return view('web.webinar-form');
    }

    //  public function store(Request $request)
    // {
    //     $request->validate([
    //         'name' => 'required|string|max:100',
    //         'email' => 'required|email|unique:webinar_registrations,email',
    //         'phone' => 'required|digits:10|unique:webinar_registrations,phone',
    //         'course' => 'required',
    //         'address' => 'required|max:255',
    //     ]);

    //     $date = date('dmY');
    //     $prefix = 'WEBREG' . $date;

    //     // Generate unique random 3-digit number
    //     do {
    //         $randomNumber = str_pad(rand(1, 999), 3, '0', STR_PAD_LEFT);
    //         $registrationId = $prefix . $randomNumber;
    //     } while (WebinarRegistration::where('order_id', $registrationId)->exists());

    //     $registration = WebinarRegistration::create([
    //         'registration_id' => $registrationId,
    //         'order_id' => $registrationId,
    //         'name' => $request->name,
    //         'email' => $request->email,
    //         'phone' => $request->phone,
    //         'course' => $request->course,
    //         'address' => $request->address,
    //         'amount' => 100,
    //         'payment_status' => 'pending',
    //     ]);

    //     return redirect()->route('webinar.pay', $registration->id);
    // }

     public function store(Request $request)
    {
        // Validation
        $request->validate([
            'name'    => 'required|string|max:100',
            'email'   => 'required|email|unique:webinar_registrations,email',
            'phone'   => 'required|digits:10|unique:webinar_registrations,phone',
            'course'  => 'required',
            'address' => 'required|max:255',
        ]);

        // Generate Registration ID
        $date = date('dmY');
        $prefix = 'WEBREG' . $date;

        do {
            $randomNumber = str_pad(rand(1,999),3,'0',STR_PAD_LEFT);
            $registrationId = $prefix.$randomNumber;
        } while (
            WebinarRegistration::where('order_id',$registrationId)->exists()
        );

        // Save data
        $registration = WebinarRegistration::create([
            'registration_id' => $registrationId,
            'order_id'        => $registrationId,
            'name'            => $request->name,
            'email'           => $request->email,
            'phone'           => $request->phone,
            'course'          => $request->course,
            'address'         => $request->address,
            'amount'          => 100,
            'payment_status'  => 'pending',
        ]);

        // Send email to company
        Mail::to('enquiry@skillsgrow.co.in')
            ->send(new WebinarConfirmationMail($registration));

        // Redirect thank you page
        return redirect()
            ->route('web.webinar-thankyou')
            ->with('success','Registration successful');
    }
}
