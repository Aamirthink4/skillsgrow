<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Faculty;
use Illuminate\Support\Facades\Storage;

class FacultyController extends Controller
{
      public function index()
    {
        $faculties = Faculty::paginate(10);
        return view('admin.faculties.index', compact('faculties'));
    }

     public function create()
    {
        return view('admin.faculties.create');
    }

     public function store(Request $request)
    {
            $data = $request->validate([
                'name' => 'required|string|max:255',
                'profile' => 'nullable|string|max:255',
                'experience' => 'nullable|string|max:255',
                'status' => 'boolean',
                'image' => 'nullable|image|max:2048',                
            ]);

            $data['status'] = $request->has('status');
            
            if ($request->hasFile('image')) {
                $data['image'] = $request->file('image')->store('faculties', 'public');
            }    
            Faculty::create($data);

            return redirect()->route('admin.faculties.index')->with('success', 'Faculty created successfully.');

    }

       public function edit(Faculty $faculty)
    {
        return view('admin.faculties.create', compact('faculty'));
    }

      public function update(Request $request,Faculty $faculty )
    {
       
            $data = $request->validate([
                'name' => 'required|string|max:255',
                'profile' => 'nullable|string|max:255',
                'experience' => 'nullable|string|max:255',
                'status' => 'boolean',
                'image' => 'nullable|image|max:2048',
        ]);

        $data['status'] = $request->has('status');

        if ($request->hasFile('image')) {
            if ($faculty->image) {
                Storage::disk('public')->delete($faculty->image);
            }
            $data['image'] = $request->file('image')->store('faculties', 'public');
        }

        $faculty->update($data);

        return redirect()->route('admin.faculties.index')->with('success', 'faculty updated successfully.');

    }

     public function destroy(Faculty $faculty)
    {
         if ($faculty->image && Storage::disk('public')->exists($faculty->image)) {
        Storage::disk('public')->delete($faculty->image);
        }
        $faculty->delete();

        return redirect()->route('admin.faculties.index')->with('success', 'faculty deleted.');
    }
}
