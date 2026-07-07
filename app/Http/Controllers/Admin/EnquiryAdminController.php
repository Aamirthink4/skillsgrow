<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Enquiry;

class EnquiryAdminController extends Controller
{

    public function index(Request $request)
    {
        $query = Enquiry::query();

        if ($request->search) {

            $query->where(function ($q) use ($request) {

                $q->where('name', 'like', '%' . $request->search . '%')
                    ->orWhere('email', 'like', '%' . $request->search . '%')
                    ->orWhere('phone', 'like', '%' . $request->search . '%');
            });
        }

        $enquiries = $query->latest()->paginate(10);

        return view('admin.enquiries.index', compact('enquiries'));
    }

    public function destroy($id)
    {
        $enquiry = Enquiry::findOrFail($id);
        $enquiry->delete();

        return redirect()->back()->with('success', 'Record Deleted Successfully');
    }
}
