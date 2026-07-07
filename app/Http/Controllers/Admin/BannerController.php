<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Banner;
use Illuminate\Support\Facades\Storage;

class BannerController extends Controller
{
     public function index()
    {
        $banners = Banner::orderBy('order')->get();
        return view('admin.banners.index', compact('banners'));
    }

     public function create()
    {
        return view('admin.banners.create');
    }

     public function store(Request $request)
    {
       
            $data = $request->validate([
                'title' => 'nullable|string|max:255',
                'sub_title' => 'nullable|string|max:255',
                'description' => 'nullable|string',
                'order' => 'nullable|integer',
                'status' => 'boolean',
                'image' => 'required|image|max:2048',                
            ]);

            $data['status'] = $request->has('status');

           
            if ($request->hasFile('image')) {
                $data['image'] = $request->file('image')->store('banners', 'public');
            }    
            Banner::create($data);

            return redirect()->route('admin.banners.index')->with('success', 'Banner created successfully.');

    }

      public function edit(Banner $banner)
    {
        return view('admin.banners.create', compact('banner'));
    }

    public function update(Request $request,Banner $banner )
    {
       
            $data = $request->validate([
            'title' => 'nullable|string|max:255',
            'sub_title' => 'nullable|string|max:255',
            'description' => 'nullable|string',
            'link' => 'nullable|url',
            'order' => 'nullable|integer',
            'status' => 'boolean',
        ]);

        $data['status'] = $request->has('status');

        if ($request->hasFile('image')) {
            if ($banner->image) {
                Storage::disk('public')->delete($banner->image);
            }
            $data['image'] = $request->file('image')->store('banners', 'public');
        }

        $banner->update($data);

        return redirect()->route('admin.banners.index')->with('success', 'Banner updated successfully.');

    }

     public function destroy(Banner $banner)
    {
         if ($banner->image && Storage::disk('public')->exists($banner->image)) {
        Storage::disk('public')->delete($banner->image);
        }
        $banner->delete();

        return redirect()->route('admin.banners.index')->with('success', 'Banner deleted.');
    }
}
