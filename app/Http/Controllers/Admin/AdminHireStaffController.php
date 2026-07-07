<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\HireStaffRequest;
use App\Exports\HireStaffRequestsExport;
use Maatwebsite\Excel\Facades\Excel;

class AdminHireStaffController extends Controller
{
    public function index()
    {
        $requests = HireStaffRequest::latest()->paginate(20);
        return view('admin.hire_staff_requests.index', compact('requests'));
    }

    public function export()
    {
        return Excel::download(
            new HireStaffRequestsExport,
            'hire_staff_requests_' . now()->format('d-m-Y') . '.xlsx'
        );
    }
}
