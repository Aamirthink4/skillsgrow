<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use App\Models\EnrollNow;
use App\Models\WebinarRegistration;
use App\Models\HireStaffRequest;
use App\Models\JobApplication;
use App\Models\OnlinePayment;
use App\Models\Placement;
use App\Models\Contact;
use App\Models\Batch;

class DashboardController extends Controller
{

    public function index(Request $request)
    {
        $from = $request->from_date;
        $to   = $request->to_date;

        $filter = function ($query) use ($from, $to) {
            if ($from && $to) {
                $query->whereBetween('created_at', [$from, $to]);
            }
        };

        // Counts
        $data = [
            'Enroll' => EnrollNow::when($from && $to, $filter)->count(),
            'Webinars' => WebinarRegistration::when($from && $to, $filter)->count(),
            'Hire Staff' => HireStaffRequest::when($from && $to, $filter)->count(),
            'Job Applications' => JobApplication::when($from && $to, $filter)->count(),
            'Payments' => OnlinePayment::when($from && $to, $filter)->count(),
            'Placements' => Placement::when($from && $to, $filter)->count(),
            'Batches' => Batch::when($from && $to, $filter)->count(),
            'Enquiries' => Contact::when($from && $to, $filter)->count(),
        ];

        return view('admin.index', [
            'enrollCount' => $data['Enroll'],
            'webinarCount' => $data['Webinars'],
            'hireStaffCount' => $data['Hire Staff'],
            'jobAppCount' => $data['Job Applications'],
            'paymentCount' => $data['Payments'],
            'placementCount' => $data['Placements'],
            'batchCount' => $data['Batches'],
            'contactCount' => $data['Enquiries'],

            // VERY IMPORTANT FOR CHART
            'pieLabels' => array_keys($data),
            'pieValues' => array_values($data),
        ]);
    }
}
