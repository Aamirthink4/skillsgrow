<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\BroucherDownload;

class BrochureDownloadController extends Controller
{

    public function store(Request $request)
    {
        // Validate form
        $request->validate([
            'name' => 'required|string|max:100',
            'email' => 'required|email',
            'phone' => 'required|digits:10',
            'address' => 'nullable|string|max:255',
        ]);

        // Save enquiry
        BroucherDownload::create([
            'name'    => $request->name,
            'email'   => $request->email,
            'phone'   => $request->phone,
            'address' => $request->address
        ]);

        // Return success response for AJAX
        return response()->json([
            'status' => true,
            'message' => 'Brochure enquiry submitted successfully'
        ]);
    }

}