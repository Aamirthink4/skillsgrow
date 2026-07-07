@extends('layouts.admin.master')
@section('content')
    <form action="{{ isset($placement) ? route('admin.placements.update', $placement) : route('admin.placements.store') }}" method="POST"
        enctype="multipart/form-data" class="form-banner">
        @csrf
        @if (isset($placement))
            @method('PUT')
        @endif
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="{{ old('name', $placement->name ?? '') }}" required>
        </div>
        <div class="form-group">
            <label for="job_profile">Job Title:</label>
            <input type="text" id="job_profile" name="job_profile" value="{{ old('job_profile', $placement->job_profile ?? '') }}">
        </div>
         <div class="form-group">
            <label for="job_profile">Package:</label>
            <input type="text" id="package" name="package" value="{{ old('package', $placement->package ?? '') }}">
        </div>
         <div class="form-group">
            <label for="company">Company:</label>
            <input type="text" id="company" name="company" value="{{ old('company', $placement->company ?? '') }}">
        </div>
        <div class="form-group checkbox-group">
            <label for="status">Status:</label>
            <input type="checkbox" id="status" name="status" value="1"
                {{ old('status', $placement->status ?? true) ? 'checked' : '' }}>
            <span>Active</span>
        </div>
        <div class="form-group">
            <label for="image">Placement Image:</label><br>
            @if (isset($placement) && $placement->image)
                <img src="{{ asset('storage/' . $placement->image) }}" width="120" class="banner-preview"><br>
            @endif
            <input type="file" id="image" name="image">
        </div>
        <div class="form-group">
            <button type="submit" class="btn-submit">
            {{ isset($placement) ? 'Update' : 'Create' }}
            </button>
            <button type="button" class="back btn-secondary"
                onclick="window.location='{{ route('admin.placements.index') }}'">
                Back
            </button>
        </div>
    </form>
@endsection
