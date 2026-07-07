<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HeaderSetting;
use App\Models\Course;

class AdvancedController extends Controller
{
      public function index()
    {
       $data['course'] = Course::where('title', 'LIKE','Basic%')->where('status', 1)->first();
       $data['header_setting'] = HeaderSetting::first();
        return view('web.advanced',$data); 
    }
}
