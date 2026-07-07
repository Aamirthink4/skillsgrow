<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Placement;
use Illuminate\Support\Facades\Storage;

class PlacementController extends Controller
{
     public function index()
    {
        $placements = Placement::paginate(10);
        return view('admin.placements.index', compact('placements'));
    }

     public function create()
    {
        return view('admin.placements.create');
    }

     public function store(Request $request)
    {
            $data = $request->validate([
                'name' => 'required|string|max:255',
                'job_profile' => 'nullable|string|max:255',
                'package' => 'nullable|string|max:255',
                'company' => 'nullable|string|max:255',
                'status' => 'boolean',
                'image' => 'nullable|image|max:2048',                
            ]);

            $data['status'] = $request->has('status');
            
            if ($request->hasFile('image')) {
                $data['image'] = $request->file('image')->store('placements', 'public');
            }    
            Placement::create($data);

            return redirect()->route('admin.placements.index')->with('success', 'Placement created successfully.');

    }

       public function edit(Placement $placement)
    {
        return view('admin.placements.create', compact('placement'));
    }

      public function update(Request $request,Placement $placement )
    {
       
            $data = $request->validate([
                'name' => 'required|string|max:255',
                'job_profile' => 'nullable|string|max:255',
                'package' => 'nullable|string|max:255',
                'company' => 'nullable|string|max:255',
                'status' => 'boolean',
                'image' => 'nullable|image|max:2048',
        ]);

        $data['status'] = $request->has('status');

        if ($request->hasFile('image')) {
            if ($placement->image) {
                Storage::disk('public')->delete($placement->image);
            }
            $data['image'] = $request->file('image')->store('placements', 'public');
        }

        $placement->update($data);

        return redirect()->route('admin.placements.index')->with('success', 'Placement updated successfully.');

    }

     public function destroy(Placement $placement)
    {
         if ($placement->image && Storage::disk('public')->exists($placement->image)) {
        Storage::disk('public')->delete($placement->image);
        }
        $placement->delete();

        return redirect()->route('admin.placements.index')->with('success', 'Placement deleted.');
    }

}
