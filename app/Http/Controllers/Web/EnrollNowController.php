<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Batch;
use App\Models\HeaderSetting;
use App\Models\BatchLocation;
use App\Models\BatchMonth;
use App\Models\EnrollNow;
use App\Mail\EnrollNowMail;
use Illuminate\Support\Facades\Mail;
use PDF;
use Carbon\Carbon;


class EnrollNowController extends Controller
{
    public function index()
    {
        $data['header_setting'] = HeaderSetting::first();
        $data['locations'] = BatchLocation::where('status', 1)->get();

        $today = now()->startOfDay();

        // Only future batches
        $batches = Batch::where('course', 'Digital Marketing')
            ->where('status', 1)
            ->whereDate('start_date', '>=', $today)
            ->get();

        // Group batches by month number
        $groupedBatches = $batches->groupBy(function ($batch) {
            return \Carbon\Carbon::parse($batch->start_date)->month;
        });

        $data['groupedBatches'] = $groupedBatches;

        // Default month = first upcoming month
        $data['defaultMonth'] = $groupedBatches->keys()->first();

        return view('web.enrollnow', $data);
    }


    public function indexit()
    {

        $data['header_setting'] = HeaderSetting::first();
        $data['locations'] = BatchLocation::where('status', 1)->get();

        $today = now()->startOfDay();

        // Only future batches
        $batches = Batch::where('course', 'Information Technology')
            ->where('status', 1)
            ->whereDate('start_date', '>=', $today)
            ->orderBy('start_date')
            ->get();

        // Group batches by month number
        $groupedBatches = $batches->groupBy(function ($batch) {
            return \Carbon\Carbon::parse($batch->start_date)->month;
        });

        $data['groupedBatches'] = $groupedBatches;

        // Default month = first upcoming month
        $data['defaultMonth'] = $groupedBatches->keys()->first();
        return view('web.enrollnowit', $data);
    }

    public function store(Request $request)
    {

        $data = $request->validate([
            'occupation' => 'required',
            'candidate_name' => 'required',
            'father_name' => 'required',
            'gender' => 'required',
            'dob' => 'required|date',
            'phone' => 'required',
            'amount' => 'nullable',
            'alt_phone' => 'nullable',
            'email' => 'required|email',
            'permanent_address' => 'required',
            'present_address' => 'required',
            'course' => 'required',
            'edu_twe_degree' => 'required',
            'edu_twe_year' => 'required',
            'edu_twe_status' => 'required',
            'edu_ug_degree' => 'nullable',
            'edu_ug_year' => 'nullable',
            'edu_ug_status' => 'nullable',
            'edu_pg_degree' => 'nullable',
            'edu_pg_year' => 'nullable',
            'edu_pg_status' => 'nullable',
            'batch_id' => 'required',
            'why_join' => 'required',
            'hear_about' => 'required',
            'other_specify_here' => 'required_if:hear_about,Other',
            'address'   => 'required',
            'address.*' => 'exists:batch_locations,id',
        ]);
        // Save

        //     $enroll = EnrollNow::create($data);
        //     $info = EnrollNow::with('batch')->find($enroll->id);
        //     if ($info->batch->capacity <= 0) {
        //     throw new \Exception('No seats available');
        // }
        //    Batch::where('id', $data['batch_id'])->decrement('capacity', 1);


        // Generate PDF
        // $pdf = PDF::loadView('pdf.enrollnow', compact('info'));

        // $companyEmail = "info@skillsgrow.co.in";
        // $emails = [$companyEmail, $data['email']];
        // Send Email With Attachment
        // Mail::to($emails)->send(new EnrollNowMail($data, $pdf));

        // return redirect()->back()->with('success', 'Form submitted successfully!');

        // $batch = Batch::findOrFail($data['batch_id']);
        // if($batch->capacity <= 0) {
        //     return back()->with('error', 'No seats available');
        // }

        $enroll = EnrollNow::create(array_merge($data, [
            'batch_location' => $request->address,
            'payment_status' => 'pending',
            'order_id' => 'ORD_' . time()
        ]));

        return redirect()->route('ccavenue.pay', $enroll->id);
    }
}
