@extends('layouts.admin.master')
@section('content')
    <div class="banner-page">
        <h1 class="page-title">faculties</h1>
        <a href="{{ route('admin.faculties.create') }}" class="btn-add">Add New Faculty</a>
        <table class="banner-table">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Profile</th>
                    <th>Experience</th>
                    <th>Image</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($faculties as $faculty)
                    <tr>
                        <td>{{ $faculty->name }}</td>
                        <td>{{ $faculty->profile }}</td>
                        <td>{{ $faculty->experience }}</td>
                        <td><img src="{{ asset('storage/' . $faculty->image) }}" width="100" class="banner-image"></td>
                        <td>
                            <span class="status {{ $faculty->status ? 'active' : 'inactive' }}">
                                {{ $faculty->status ? 'Active' : 'Inactive' }}
                            </span>
                        </td>
                        <td class="action-buttons">
                            <a href="{{ route('admin.faculties.edit', $faculty) }}" class="btn-edit">Edit</a>
                            <form action="{{ route('admin.faculties.destroy', $faculty) }}" method="POST"
                                style="display:inline;">
                                @csrf @method('DELETE')
                                <button class="btn-delete" onclick="return confirm('Delete this faculty?')">Delete</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
         <div class="mt-4">
            {{ $faculties->links('vendor.pagination.admin') }}
        </div>
    </div>
@endsection
