<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\BatchMonth;
use Illuminate\Http\Request;

class BatchMonthController extends Controller
{
    public function index()
    {
        $months = BatchMonth::paginate(10);
        return view('admin.batch-months.index', compact('months'));
    }

    public function create()
    {
        return view('admin.batch-months.create');
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'name' => 'required|unique:batch_months,name',
            'status' => 'boolean',
        ]);

        $data['status'] = $request->has('status');

        BatchMonth::create($data);

        return redirect()->route('admin.batch-months.index')
            ->with('success', 'Batch Month created successfully');
    }

    public function edit(BatchMonth $batchMonth)
    {
        return view('admin.batch-months.create', compact('batchMonth'));
    }

    public function update(Request $request, BatchMonth $batchMonth)
    {
        $data = $request->validate([
            'name' => 'required|unique:batch_months,name,' . $batchMonth->id,
            'status' => 'boolean',
        ]);

        $data['status'] = $request->has('status');

        $batchMonth->update($data);

        return redirect()->route('admin.batch-months.index')
            ->with('success', 'Batch Month updated successfully');
    }

    public function destroy(BatchMonth $batchMonth)
    {
        $batchMonth->delete();

        return redirect()->route('admin.batch-months.index')
            ->with('success', 'Batch Month deleted');
    }
}
