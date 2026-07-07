@extends('layouts.admin.master')

@section('content')
<form action="{{ isset($course) ? route('admin.courses.update', $course->id) : route('admin.courses.store') }}"
      method="POST" enctype="multipart/form-data" class="form-banner">

    @csrf
    @if(isset($course)) @method('PUT') @endif

    <div class="form-group">
            <label for="course_name">Course Name:<span style="color:red">*</span></label>
            <select name="course_name"  class="form-control" required>
                <option value="">Select</option>
                <option value="Digital Marketing" {{ old('course_name', $course->course_name ?? '') == 'Digital Marketing' ? 'selected' : '' }}>Digital Marketing</option>
                <option value="Information Technology" {{ old('course_name', $course->course_name ?? '') == 'Information Technology' ? 'selected' : '' }}>Information Technology (IT)</option>
             </select>
    </div>
    <div class="form-group">
        <label>Title <span style="color:red">*</span></label>
        <input type="text" name="title" value="{{ old('title', $course->title ?? '') }}" class="form-control" required>
    </div>

     <div class="form-group">
        <label for="description">Description:</label>
        <textarea id="description" name="description" class="form-control">{{ old('description', $course->description ?? '') }}</textarea>
    </div>

    <div class="form-group">
        <label>Image</label><br>
        @if(isset($course) && $course->image)
            <img src="{{ asset('storage/' . $course->image) }}" width="120" style="margin-bottom:10px;"><br>
        @endif
        <input type="file" name="image" class="form-control">
    </div>

    <div class="form-group checkbox-group">
        <label>Status:</label>
        <input type="checkbox" name="status" value="1" {{ old('status', $course->status ?? true) ? 'checked' : '' }}>
        <span>Active</span>
    </div>

    <div class="form-group">
        <button type="submit" class="btn btn-primary">
            {{ isset($course) ? 'Update' : 'Create' }}
        </button>
         <button type="button" class="back btn-secondary"
                onclick="window.location='{{ route('admin.courses.index') }}'">
                Back
        </button>
    </div>
</form>


@endsection
