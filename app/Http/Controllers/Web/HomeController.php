<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Banner;
use App\Models\HeaderSetting;
use App\Models\Course;

class HomeController extends Controller
{
    public function index()
    {
        $data['banners'] = Banner::orderBy('order', 'asc')->where('status', 1)->get(); 
        $data['courses'] = Course::get(); 
		$data['digitalMarketing'] = Course::where('course_name', 'Digital Marketing')->where('status', 1)->get();
        $data['iT'] = Course::where('course_name', 'Information Technology')->where('status', 1)->get(); 
        $data['header_setting'] = HeaderSetting::first();
        return view('web.index',$data); 
    }
	
	    public function privacy()
    {
        $data['header_setting'] = HeaderSetting::first();
        return view('web.privacy',$data); 
    }

      public function terms()
    {
        $data['header_setting'] = HeaderSetting::first();
        return view('web.terms',$data); 
    }

      public function refund()
    {
        $data['header_setting'] = HeaderSetting::first();
        return view('web.refund',$data); 
    }
}
