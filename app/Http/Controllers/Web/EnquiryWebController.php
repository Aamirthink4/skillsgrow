<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Enquiry;

class EnquiryWebController extends Controller
{
    public function store(Request $request)
    {
        
        $request->validate([
            'name' => 'required',
            'email' => 'required|email',
            'phone' => 'required|digits:10',
            'course' => 'required',
            'message' => 'nullable',
            'consent' => 'accepted'
        ]);

        Enquiry::create($request->all());

        return response()->json([
            'status' => true,
            'message' => 'Enquiry submitted successfully'
        ]);
    }
}