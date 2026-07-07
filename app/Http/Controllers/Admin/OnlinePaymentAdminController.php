<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\OnlinePayment;
use Maatwebsite\Excel\Facades\Excel;
use App\Exports\OnlinePaymentExport;

class OnlinePaymentAdminController extends Controller
{
    public function index(Request $request)
    {
        $query = OnlinePayment::latest();

        // Search Filter
        if ($request->search) {
            $search = $request->search;

            $query->where(function ($q) use ($search) {
                $q->where('order_id', 'LIKE', "%$search%")
                  ->orWhere('course', 'LIKE', "%$search%")
                  ->orWhere('name', 'LIKE', "%$search%")
                  ->orWhere('phone', 'LIKE', "%$search%")
                  ->orWhere('email', 'LIKE', "%$search%");
            });
        }

        $details = $query->paginate(10)->appends($request->all());

        return view('admin.online-payment.index', compact('details'));
    }

    public function exportExcel()
    {
        return Excel::download(new OnlinePaymentExport, 'OnlinePaymentDetails.xlsx');
    }
    public function destroy($id)
    {
        $data = OnlinePayment::findOrFail($id);
        $data->delete();

        return redirect()->back()->with('success', 'Record deleted successfully');
    }
}
