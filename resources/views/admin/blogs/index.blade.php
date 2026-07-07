@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <!-- HEADER -->
    <div class="page-header">
        <h1>Blogs</h1>
            <a href="{{ route('admin.blogs.create') }}" class="btn-add">Add Blog</a>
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
                @foreach($blogs as $index => $blog)
                    <tr>
                        <td>{{ $index + 1 }}</td>
                        <td>{{ $blog->title }}</td>
                        <td>{{ Str::limit($blog->description, 60) }}</td>
                        <td><img src="{{ asset('storage/' . $blog->image) }}" width="100" class="banner-image"></td>
                        <td>
                            <span class="status {{ $blog->status ? 'active' : 'inactive' }}">
                                {{ $blog->status ? 'Active' : 'Inactive' }}
                            </span>
                        </td>

                        <td class="action-buttons">
                            <a href="{{ route('admin.blogs.edit', $blog->id) }}" class="btn-edit">Edit</a>

                            <form action="{{ route('admin.blogs.destroy', $blog->id) }}" method="POST" style="display:inline;">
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
            {{ $blogs->links('vendor.pagination.admin') }}
        </div>

    </div>

</div>

@endsection
