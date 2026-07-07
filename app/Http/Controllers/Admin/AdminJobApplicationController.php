<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\JobApplication;
use App\Exports\JobApplicationsExport;
use Maatwebsite\Excel\Facades\Excel;

class AdminJobApplicationController extends Controller
{
    public function index()
    {
        $applications = JobApplication::latest()->paginate(20);

        return view('admin.job_applications.index', compact('applications'));
    }

    public function export()
    {
        return Excel::download(
            new JobApplicationsExport,
            'job_applications_' . now()->format('d-m-Y') . '.xlsx'
        );
    }
}
