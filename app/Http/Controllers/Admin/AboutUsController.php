<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\AboutUs;
use Illuminate\Support\Facades\Storage;

class AboutUsController extends Controller
{
     public function index()
    {
        $abouts = AboutUs::paginate(10);
        return view('admin.about.index', compact('abouts'));
    }

     public function create()
    {
        return view('admin.about.create');
    }

      public function store(Request $request)
    {
         $data = $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'image' => 'required|image|mimes:jpeg,png,jpg,gif,webp',
            'status' => 'boolean',
        ]);

        $data['status'] = $request->has('status');

        if ($request->hasFile('image')) {
            $data['image'] = $request->file('image')->store('about', 'public');
        }

        AboutUs::create($data);
        return redirect()->route('admin.abouts.index')->with('success', 'About Us created successfully.');
    }

     public function edit(AboutUs $about)
    {
        return view('admin.about.create', compact('about'));
    }

     public function update(Request $request, AboutUs $about)
    {
        $data = $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif,webp',
            'status' => 'boolean',
        ]);
        
        $data['status'] = $request->has('status');

          if ($request->hasFile('image')) {
            if ($about->image) {
                Storage::disk('public')->delete($about->image);
            }
            $data['image'] = $request->file('image')->store('abouts', 'public');
        }

        $about->update($data);
        return redirect()->route('admin.abouts.index')->with('success', 'About Us updated successfully.');

    }

      public function destroy(AboutUs $about)
    {
        $about->delete();
        return redirect()->route('admin.abouts.index')->with('success', 'About Us deleted.');
    }
}
