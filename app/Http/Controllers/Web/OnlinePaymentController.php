<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HeaderSetting;
use Illuminate\Support\Facades\Mail;
use App\Models\OnlinePayment;
use App\Mail\OnlinePaymentMail;

class OnlinePaymentController extends Controller
{
    public function index()
    {
        $data['header_setting'] = HeaderSetting::first();
        return view('web.online-payment', $data);
    }

    public function store(Request $request)
    {
        // Validate Form Data
        $request->validate([
            'name'   => 'required|string|max:100',
            'email'  => 'required|email',
            'phone'  => 'required',
            'course' => 'required',
            'amount' => 'required|numeric|min:1'
        ]);

        // Save Message to Database
        $onlinePayment = OnlinePayment::create([
            'name' => $request->name,
            'email' => $request->email,
            'phone' => $request->phone,
            'course' => $request->course,
            'amount' => $request->amount,
            'message' => $request->message,
            'payment_status' => 'pending',
            'order_id' => 'OP_' . time(),
        ]);

        // Company Email Address (your Gmail)
        // $companyEmail = "Enquiry@skillsgrow.co.in";
        // $emails = [$companyEmail];
        // Mail::to($emails)->send(
        //     new OnlinePaymentMail(
        //         $request->name,
        //         $request->email,
        //         $request->phone,
        //         $request->course,
        //         $request->amount,
        //         $request->message
        //     )
        // );
        $header_setting = session('header_setting', HeaderSetting::first());
        return redirect()->route('ccavenueOnlinePayment.pay', $onlinePayment->id);
        //   return redirect()->back()->with('header_setting', $header_setting);
    }
}
