<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\WebinarRegistration;
use App\Exports\WebinarExport;
use Maatwebsite\Excel\Facades\Excel;

class WebinarAdminController extends Controller
{
    public function index()
    {
        $webinars = WebinarRegistration::latest()->paginate(10);
        return view('admin.webinars.index', compact('webinars'));
    }

    public function create()
    {
        return view('admin.webinars.create');
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'registration_id' => 'required|unique:webinar_registrations',
            'name' => 'required',
            'email' => 'required|email',
            'phone' => 'required',
            'course' => 'required',
            'address' => 'nullable',
            'amount' => 'required|numeric',
            'payment_status' => 'required'
        ]);

        WebinarRegistration::create($data);

        return redirect()->route('admin.webinars.index')
            ->with('success','Webinar added successfully');
    }

    public function edit(WebinarRegistration $webinar)
    {
        return view('admin.webinars.create', compact('webinar'));
    }

    public function update(Request $request, WebinarRegistration $webinar)
    {
        $data = $request->validate([
            'registration_id' => 'required',
            'name' => 'required',
            'email' => 'required|email',
            'phone' => 'required',
            'course' => 'required',
            'address' => 'nullable',
            'amount' => 'required|numeric',
            'payment_status' => 'required'
        ]);

        $webinar->update($data);

        return redirect()->route('admin.webinars.index')
            ->with('success','Webinar updated successfully');
    }

    public function destroy(WebinarRegistration $webinar)
    {
        $webinar->delete();

        return redirect()->route('admin.webinars.index')
            ->with('success','Webinar deleted');
    }

    public function export()
    {
        return Excel::download(new WebinarExport, 'webinars.xlsx');
    }
}
