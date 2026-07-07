<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\HeaderSetting;
use App\Models\Blog;

class BlogController extends Controller
{
     public function index()
    {
        $data['blogs'] = Blog::where('status', 1)->get(); 
        $data['header_setting'] = HeaderSetting::first();
        return view('web.blog',$data); 
    }
      public function detail($slug)
    {
        $data['blogs'] = Blog::where('slug', $slug)->firstOrFail(); 
        $data['header_setting'] = HeaderSetting::first();
            return view('web.blog-details', $data);
    }

    
}
