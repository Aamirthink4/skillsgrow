<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\BatchMonth;
use App\Models\Batch;

class BatchController extends Controller
{
     public function index()
    {
        $batches = Batch::paginate(10);
        return view('admin.batches.index', compact('batches'));
    }

    public function create()
    {
            $months = BatchMonth::where('status',1)->get();
            return view('admin.batches.create', compact('months'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'batch_name' => 'required',
			'course' => 'required',
            'batch_month' => 'required',
            'start_date' => 'required',
            'days' => 'required',
            'timing' => 'required',
            'status' => 'boolean',
                        'capacity' => 'required',
        ]);
        
        $data['status'] = $request->has('status');

        Batch::create($request->all());

        return redirect()->route('admin.batches.index')->with('success', 'Batch created successfully!');
    }

    public function edit(Batch $batch)
    {
        $months = BatchMonth::where('status',1)->get();
        return view('admin.batches.create', compact('batch','months'));
    }

     public function update(Request $request,Batch $batch )
    {
       
            $data = $request->validate([
            'batch_name' => 'required',
		    'course' => 'required',
            'batch_month' => 'required',
            'start_date' => 'required',
            'days' => 'required',
            'timing' => 'required',
            'status' => 'boolean',
            'capacity' => 'required',
        ]);

        $data['status'] = $request->has('status');
        $batch->update($data);

        // return redirect()->route('admin.batches.index')->with('success', 'Batch updated successfully.');
        return redirect()
        ->route('admin.batches.index', ['page' => $request->page])
        ->with('success', 'Batch updated successfully.');


    }

    public function destroy(Batch $batch)
    {
        $batch->delete();

        return redirect()->route('admin.batches.index')->with('success', 'Batch deleted.');
    }

    
}
