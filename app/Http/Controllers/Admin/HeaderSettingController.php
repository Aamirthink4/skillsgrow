<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HeaderSetting;

class HeaderSettingController extends Controller
{
     public function index()
    {
        $setting = HeaderSetting::firstOrCreate([]);
        return view('admin.header-setting.index', compact('setting'));
    }

    public function update(Request $request)
    {
        $data = $request->validate([
            'title' => 'nullable|string',
            'email' => 'nullable|email',
            'phone' => 'nullable|string',
            'whatsapp' => 'nullable|string',
            'address' => 'nullable|string',
            'working_hours' => 'nullable|string',

            'show_facebook' => 'boolean',
            'facebook_url' => 'nullable|url',

            'show_twitter' => 'boolean',
            'twitter_url' => 'nullable|url',

            'show_instagram' => 'boolean',
            'instagram_url' => 'nullable|url',

            'show_linkedin' => 'boolean',
            'linkedin_url' => 'nullable|url',

            'show_youtube' => 'boolean',
            'youtube_url' => 'nullable|url',
        ]);
        $setting = HeaderSetting::first();
        $setting->update($data);

        return back()->with('success', 'Settings updated successfully.');
    }
}
