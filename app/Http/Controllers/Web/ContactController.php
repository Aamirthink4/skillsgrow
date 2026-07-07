<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;
use App\Models\Contact;
use App\Mail\ContactMail;
use App\Models\HeaderSetting;

class ContactController extends Controller
{
    public function index()
    {
        $data['header_setting'] = HeaderSetting::first();
        return view('web.contact',$data); 
    }

     public function submit(Request $request)
    {
        // Validate Form Data
        $request->validate([
            'name'    => 'required|string|max:100',
            'email'   => 'required|email',
            'phone'   => 'required',
			'course'   => 'required',
           
        ]);

        // Save Message to Database
        Contact::create([
            'name'    => $request->name,
            'email'   => $request->email,
            'phone'   => $request->phone,
			'course'   => $request->course,
            'message' => $request->message,
        ]);

        // Company Email Address (your Gmail)
        $companyEmail = "Enquiry@skillsgrow.co.in";
        // $companyEmail = "kayum87098@gmail.com";
        
        // $companyEmail = "tech.thinkadvertizing@gmail.com";

        //  Send Email to Company with user details
         Mail::to($companyEmail)->send(
            new ContactMail(
                $request->name,
                $request->email,
                $request->phone,
                $request->message,
				$request->course,
            )
        );
 $header_setting = session('header_setting', HeaderSetting::first());
    return view('web.thankyou', compact('header_setting'));

    }
}
