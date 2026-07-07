<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HeaderSetting;
use App\Models\Placement;


class PlacementWebController extends Controller
{
     public function index()
    {        
        $data['placements'] = Placement::where('status', 1)->get(); 
        $data['header_setting'] = HeaderSetting::first();
        return view('web.placement',$data); 
    }
}
