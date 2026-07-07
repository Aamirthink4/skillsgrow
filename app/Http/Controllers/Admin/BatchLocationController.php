<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\BatchLocation;
use Illuminate\Http\Request;

class BatchLocationController extends Controller
{
    public function index()
    {
        $locations = BatchLocation::paginate(10);
        return view('admin.batch-locations.index', compact('locations'));
    }

    public function create()
    {
        return view('admin.batch-locations.create');
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'name' => 'required|unique:batch_locations,name',
            'address' => 'required',
            'status' => 'boolean',
        ]);

        $data['status'] = $request->has('status');

        BatchLocation::create($data);

        return redirect()->route('admin.batch-locations.index')
            ->with('success', 'Batch Location created successfully');
    }

    public function edit(BatchLocation $batchLocation)
    {
        return view('admin.batch-locations.create', compact('batchLocation'));
    }

    public function update(Request $request, BatchLocation $batchLocation)
    {
        $data = $request->validate([
            'name' => 'required|unique:batch_locations,name,' . $batchLocation->id,
            'address' => 'required',
            'status' => 'boolean',
        ]);

        $data['status'] = $request->has('status');

        $batchLocation->update($data);

        return redirect()->route('admin.batch-locations.index')
            ->with('success', 'Batch Location updated successfully');
    }

    public function destroy(BatchLocation $batchLocation)
    {
        $batchLocation->delete();

        return redirect()->route('admin.batch-locations.index')
            ->with('success', 'Batch Location deleted');
    }
}

