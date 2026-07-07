<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\EnrollNow;
use App\Models\BatchLocation;
use Maatwebsite\Excel\Facades\Excel;
use App\Exports\ApplyNowExport;

class ApplyNowController extends Controller
{
    public function index(Request $request)
{
    $query = EnrollNow::with('batch')->latest();

    // Single Search Filter
    if ($request->search) {
        $search = $request->search;

        $query->where(function ($q) use ($search) {
            $q->where('candidate_name', 'LIKE', "%$search%")
              ->orWhere('course', 'LIKE', "%$search%")
              ->orWhere('phone', 'LIKE', "%$search%")
              ->orWhere('email', 'LIKE', "%$search%")
              ->orWhere('order_id', 'LIKE', "%$search%")
              ->orWhereHas('batch', function ($q2) use ($search) {
                  $q2->where('batch_name', 'LIKE', "%$search%");
              });
        });
    }

    $details = $query->paginate(10)->appends($request->all());
    $allLocations = BatchLocation::pluck('address', 'id');

    return view('admin.apply-now.index', compact('details', 'allLocations'));
}



    public function exportExcel()
    {
        return Excel::download(new ApplyNowExport, 'ApplyNowDetail.xlsx');
    }

    public function destroy($id)
    {
        $record = EnrollNow::findOrFail($id);
        $record->delete();

        return redirect()
            ->back()
            ->with('success', 'Record deleted successfully.');
    }
}
