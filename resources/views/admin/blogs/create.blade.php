@extends('layouts.admin.master')

@section('content')
<form action="{{ isset($blog) ? route('admin.blogs.update', $blog->id) : route('admin.blogs.store') }}"
      method="POST" enctype="multipart/form-data" class="form-banner">

    @csrf
    @if(isset($blog)) @method('PUT') @endif

    <div class="form-group">
        <label>Title <span style="color:red">*</span></label>
        <input type="text" name="title" value="{{ old('title', $blog->title ?? '') }}" class="form-control" required>
    </div>
 <div class="form-group">
        <label>Slug <span style="color:red">*</span></label>
        <input type="slug" name="slug" value="{{ old('slug', $blog->slug ?? '') }}" class="form-control" required>
    </div>
     <div class="form-group">
        <label for="description">Description:</label>
        <textarea id="description" name="description" class="form-control">{{ old('description', $blog->description ?? '') }}</textarea>
    </div>

    <div class="form-group">
        <label>Image</label><br>
        @if(isset($blog) && $blog->image)
            <img src="{{ asset('storage/' . $blog->image) }}" width="120" style="margin-bottom:10px;"><br>
        @endif
        <input type="file" name="image" class="form-control">
    </div>

    <div class="form-group checkbox-group">
        <label>Status:</label>
        <input type="checkbox" name="status" value="1" {{ old('status', $blog->status ?? true) ? 'checked' : '' }}>
        <span>Active</span>
    </div>

    <div class="form-group">
        <button type="submit" class="btn btn-primary">
            {{ isset($blog) ? 'Update' : 'Create' }}
        </button>
         <button type="button" class="back btn-secondary"
                onclick="window.location='{{ route('admin.blogs.index') }}'">
                Back
        </button>
    </div>
</form>


@endsection
