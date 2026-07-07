<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Contact;
use Maatwebsite\Excel\Facades\Excel;
use App\Exports\ContactExport;

class AdminContactController extends Controller
{
    public function index()
    {
        $details = Contact::latest()->paginate(10);
        return view('admin.contact.index', compact('details'));
    }

        public function exportExcel()
    {
        return Excel::download(new ContactExport, 'AllEnquiryDetails.xlsx');
    }
}
