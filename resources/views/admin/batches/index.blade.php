@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <!-- HEADER -->
    <div class="page-header">
        <h1>Batch</h1>
            <a href="{{ route('admin.batches.create') }}" class="btn-add">Add Batch</a>
    </div>


    <!-- MAIN CARD -->
    <div class="admin-card">

        <table class="banner-table">
            <thead>
                <tr>
                    <th>Batch Name</th>
                    <th>Course</th>
                    <th>Batch Month</th>
                    <th>Start Date</th>
                    <th>Days</th>
                    <th>Timing</th>
                    <th>Capacity</th>
                    <th>Status</th>
                    <th style="width: 160px;">Actions</th>
                </tr>
            </thead>

            <tbody>
                @foreach($batches as $index => $batch)
                    <tr>
                        <td>{{ $batch->batch_name }}</td>
                        <td>{{ $batch->course }}</td>
                        <td>{{ $batch->batch_month }}</td>
                        <td>{{ $batch->start_date }}</td>
                        <td>{{ $batch->days }}</td>
                        <td>{{ $batch->timing }}</td>
                        <td>{{ $batch->capacity }}</td>
                          <td>
                            <span class="status {{ $batch->status ? 'active' : 'inactive' }}">
                                {{ $batch->status ? 'Active' : 'Inactive' }}
                            </span>
                        </td>
                        <td class="action-buttons">
                            <a href="{{ route('admin.batches.edit', [$batch->id, 'page' => request('page')]) }}" class="btn-edit">Edit</a>

                            <form action="{{ route('admin.batches.destroy', $batch->id) }}" method="POST" style="display:inline;">
                                @csrf
                                @method('DELETE')
                                <button class="btn-delete" onclick="return confirm('Delete this record?')">Delete</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>

        <div class="mt-4">
            {{ $batches->links('vendor.pagination.admin') }}
        </div>

    </div>

</div>

@endsection