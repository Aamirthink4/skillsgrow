@extends('layouts.admin.master')
@section('content')
    <form action="{{ isset($faculty) ? route('admin.faculties.update', $faculty) : route('admin.faculties.store') }}" method="POST"
        enctype="multipart/form-data" class="form-banner">
        @csrf
        @if (isset($faculty))
            @method('PUT')
        @endif
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="{{ old('name', $faculty->name ?? '') }}" required>
        </div>
        <div class="form-group">
            <label for="job_profile">Profile:</label>
            <input type="text" id="profile" name="profile" value="{{ old('profile', $faculty->profile ?? '') }}">
        </div>
       
         <div class="form-group">
            <label for="experience">Experience:</label>
            <input type="text" id="experience" name="experience" value="{{ old('experience', $faculty->experience ?? '') }}">
        </div>
        <div class="form-group checkbox-group">
            <label for="status">Status:</label>
            <input type="checkbox" id="status" name="status" value="1"
                {{ old('status', $faculty->status ?? true) ? 'checked' : '' }}>
            <span>Active</span>
        </div>
        <div class="form-group">
            <label for="image"> Image:</label><br>
            @if (isset($faculty) && $faculty->image)
                <img src="{{ asset('storage/' . $faculty->image) }}" width="120" class="banner-preview"><br>
            @endif
            <input type="file" id="image" name="image">
        </div>
        <div class="form-group">
            <button type="submit" class="btn-submit">
            {{ isset($faculty) ? 'Update' : 'Create' }}
            </button>
            <button type="button" class="back btn-secondary"
                onclick="window.location='{{ route('admin.faculties.index') }}'">
                Back
            </button>
        </div>
    </form>
@endsection
