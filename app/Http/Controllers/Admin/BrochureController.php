<?php
namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Brochure;
use Illuminate\Support\Facades\Storage;

class BrochureController extends Controller
{
    // Show form (edit only)
    public function index()
    {
        $brochure = Brochure::first(); // only one record
        return view('admin.brochures.index', compact('brochure'));
    }

    public function store(Request $request)
    {
        //return $request;
        $request->validate([
            'title' => 'nullable|string|max:255',
             'file'  => 'required|mimes:pdf|max:50000',
        ]);

        $brochure = Brochure::first();

        $data = [
            'title' => $request->title,
            'status' => $request->has('status'),
        ];

        if ($request->hasFile('file')) {

            // delete old file
            if ($brochure && $brochure->file) {
                Storage::disk('public')->delete($brochure->file);
            }

            $data['file'] = $request->file('file')
                ->store('brochures', 'public');
        }

        // create or update
        Brochure::updateOrCreate(
            ['id' => $brochure->id ?? null],
            $data
        );

        return back()->with('success','Brochure updated successfully');
    }
}