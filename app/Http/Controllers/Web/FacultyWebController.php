<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Faculty;
use App\Models\HeaderSetting;

class FacultyWebController extends Controller
{
      public function index()
    {        
        $data['faculties'] = Faculty::where('status', 1)->get(); 
        $data['header_setting'] = HeaderSetting::first();
        return view('web.faculty',$data); 
    }
}
