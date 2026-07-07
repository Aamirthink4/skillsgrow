@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <!-- HEADER -->
    <div class="page-header">
        <h1>About Us</h1>
            <a href="{{ route('admin.abouts.create') }}" class="btn-add">Add About Us</a>
    </div>


    <!-- MAIN CARD -->
    <div class="admin-card">

        <table class="banner-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Image</th>
                    <th>Status</th>
                    <th style="width: 160px;">Actions</th>
                </tr>
            </thead>

            <tbody>
                @foreach($abouts as $index => $about)
                    <tr>
                        <td>{{ $index + 1 }}</td>
                        <td>{{ $about->title }}</td>
                        <td>{{ Str::limit($about->description, 60) }}</td>
                        <td><img src="{{ asset('storage/' . $about->image) }}" width="100" class="banner-image"></td>
                        <td>
                            <span class="status {{ $about->status ? 'active' : 'inactive' }}">
                                {{ $about->status ? 'Active' : 'Inactive' }}
                            </span>
                        </td>

                        <td class="action-buttons">
                            <a href="{{ route('admin.abouts.edit', $about->id) }}" class="btn-edit">Edit</a>

                            <form action="{{ route('admin.abouts.destroy', $about->id) }}" method="POST" style="display:inline;">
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
            {{ $abouts->links('vendor.pagination.admin') }}
        </div>

    </div>

</div>

@endsection
