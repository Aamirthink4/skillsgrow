@extends('layouts.admin.master')

@section('content')
<form action="{{ isset($about) ? route('admin.abouts.update', $about->id) : route('admin.abouts.store') }}"
      method="POST" enctype="multipart/form-data" class="form-banner">

    @csrf
    @if(isset($about)) @method('PUT') @endif

    <div class="form-group">
        <label>Title <span style="color:red">*</span></label>
        <input type="text" name="title" value="{{ old('title', $about->title ?? '') }}" class="form-control" required>
    </div>

     <div class="form-group">
        <label for="description">Description:</label>
        <textarea id="description" name="description" class="form-control">{{ old('description', $about->description ?? '') }}</textarea>
    </div>

    <div class="form-group">
        <label>Image</label><br>
        @if(isset($about) && $about->image)
            <img src="{{ asset('storage/' . $about->image) }}" width="120" style="margin-bottom:10px;"><br>
        @endif
        <input type="file" name="image" class="form-control">
    </div>

    <div class="form-group checkbox-group">
        <label>Status:</label>
        <input type="checkbox" name="status" value="1" {{ old('status', $about->status ?? true) ? 'checked' : '' }}>
        <span>Active</span>
    </div>

    <div class="form-group">
        <button type="submit" class="btn btn-primary">
            {{ isset($about) ? 'Update' : 'Create' }}
        </button>
         <button type="button" class="back btn-secondary"
                onclick="window.location='{{ route('admin.abouts.index') }}'">
                Back
        </button>
    </div>
</form>

@endsection
