@extends('layouts.admin.master')
@section('content')
    <div class="banner-page">
        <h1 class="page-title">Placements</h1>
        <a href="{{ route('admin.placements.create') }}" class="btn-add">Add New Placement</a>
        <table class="banner-table">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Job Title</th>
                    <th>Package</th>
                    <th>Company</th>
                    <th>Image</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($placements as $placement)
                    <tr>
                        <td>{{ $placement->name }}</td>
                        <td>{{ $placement->job_profile }}</td>
                        <td>{{ $placement->package }}</td>
                        <td>{{ $placement->company }}</td>
                        <td><img src="{{ asset('storage/' . $placement->image) }}" width="100" class="banner-image"></td>
                        <td>
                            <span class="status {{ $placement->status ? 'active' : 'inactive' }}">
                                {{ $placement->status ? 'Active' : 'Inactive' }}
                            </span>
                        </td>
                        <td class="action-buttons">
                            <a href="{{ route('admin.placements.edit', $placement) }}" class="btn-edit">Edit</a>
                            <form action="{{ route('admin.placements.destroy', $placement) }}" method="POST"
                                style="display:inline;">
                                @csrf @method('DELETE')
                                <button class="btn-delete" onclick="return confirm('Delete this placement?')">Delete</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
         <div class="mt-4">
            {{ $placements->links('vendor.pagination.admin') }}
        </div>
    </div>
@endsection
