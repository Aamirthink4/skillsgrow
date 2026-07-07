@extends('layouts.admin.master')

@section('content')
<div class="admin-page">

    <div class="page-header">
        <h1>Batch Locations</h1>
        <a href="{{ route('admin.batch-locations.create') }}" class="btn-add">
            Add Location
        </a>
    </div>

    <div class="admin-card">
        <table class="banner-table">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Address</th>
                    <th>Status</th>
                    <th width="160">Actions</th>
                </tr>
            </thead>

            <tbody>
                @foreach($locations as $location)
                <tr>
                    <td>{{ $location->name }}</td>
                    <td>{{ $location->address }}</td>
                    <td>
                        <span class="status {{ $location->status ? 'active' : 'inactive' }}">
                            {{ $location->status ? 'Active' : 'Inactive' }}
                        </span>
                    </td>
                    <td class="action-buttons">
                        <a href="{{ route('admin.batch-locations.edit', $location) }}" class="btn-edit">Edit</a>

                        <form action="{{ route('admin.batch-locations.destroy', $location) }}"
                              method="POST" style="display:inline">
                            @csrf @method('DELETE')
                            <button class="btn-delete"
                                onclick="return confirm('Delete this location?')">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>

        {{ $locations->links('vendor.pagination.admin') }}
    </div>
</div>
@endsection
