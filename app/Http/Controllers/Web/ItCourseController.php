<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HeaderSetting;
use App\Models\Course;

class ItCourseController extends Controller
{
       public function webDesigning()
    {
       $data['course'] = Course::where('title', 'LIKE','Web%')->where('status', 1)->first();
       $data['header_setting'] = HeaderSetting::first();
        return view('web.web-designing',$data); 
    }

         public function php()
    {
       $data['course'] = Course::where('title', 'LIKE','PHP%')->where('status', 1)->first();
       $data['header_setting'] = HeaderSetting::first();
        return view('web.php',$data); 
    }

         public function java()
    {
       $data['course'] = Course::where('title', 'LIKE','JAVA%')->where('status', 1)->first();
       $data['header_setting'] = HeaderSetting::first();
        return view('web.java',$data); 
    }
}
