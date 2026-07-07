<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HeaderSetting;
use App\Models\AboutUs;

class AboutController extends Controller
{
    public function index()
    {
        $data = [
            'aboutEdu' => AboutUs::where('status', 1)
                ->where('title', 'LIKE', 'Education coaching%')
                ->get(),

            'aboutWhy' => AboutUs::where('status', 1)
                ->where('title', 'LIKE', 'Why SkillsGrow%')
                ->get(),

            'header_setting' => HeaderSetting::first(),
        ];
        return view('web.about',$data); 
    }
}
