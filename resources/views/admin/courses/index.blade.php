@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <!-- HEADER -->
    <div class="page-header">
        <h1>Courses</h1>
            <a href="{{ route('admin.courses.create') }}" class="btn-add">Add Course</a>
    </div>


    <!-- MAIN CARD -->
    <div class="admin-card">

        <table class="banner-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Course Name</th>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Image</th>
                    <th>Status</th>
                    <th style="width: 160px;">Actions</th>
                </tr>
            </thead>

            <tbody>
                @foreach($courses as $index => $course)
                    <tr>
                        <td>{{ $index + 1 }}</td>
                        <td>{{ $course->course_name }}</td>
                        <td>{{ $course->title }}</td>
                        <td>{{ Str::limit($course->description, 60) }}</td>
                        <td><img src="{{ asset('storage/' . $course->image) }}" width="100" class="banner-image"></td>
                        <td>
                            <span class="status {{ $course->status ? 'active' : 'inactive' }}">
                                {{ $course->status ? 'Active' : 'Inactive' }}
                            </span>
                        </td>

                        <td class="action-buttons">
                            <a href="{{ route('admin.courses.edit', $course->id) }}" class="btn-edit">Edit</a>

                            <form action="{{ route('admin.courses.destroy', $course->id) }}" method="POST" style="display:inline;">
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
            {{ $courses->links('vendor.pagination.admin') }}
        </div>

    </div>

</div>

@endsection
