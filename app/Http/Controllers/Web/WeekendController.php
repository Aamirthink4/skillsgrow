<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HeaderSetting;
use App\Models\Course;

class WeekendController extends Controller
{
      public function index()
    {
       $data['course'] = Course::where('title', 'LIKE','Weekend%')->where('status', 1)->first();
       $data['header_setting'] = HeaderSetting::first();
        return view('web.weekend',$data); 
    }
}
