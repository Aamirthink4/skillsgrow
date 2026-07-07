<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\BroucherDownload;

class BrochureDownloadAdminController extends Controller
{

    public function index(Request $request)
    {
        $query = BroucherDownload::query();

        if ($request->search) {

            $query->where(function ($q) use ($request) {

                $q->where('name','like','%'.$request->search.'%')
                ->orWhere('email','like','%'.$request->search.'%')
                ->orWhere('phone','like','%'.$request->search.'%');

            });
        }

        $downloads = $query->latest()->paginate(10);

        return view('admin.brochure-downloads.index',compact('downloads'));
    }

    public function destroy($id)
    {
        BroucherDownload::findOrFail($id)->delete();

        return redirect()->back()->with('success','Record Deleted Successfully');
    }

}