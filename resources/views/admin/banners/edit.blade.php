@extends('layouts.admin.master')
@section('content')
    <form action="{{ isset($banner) ? route('admin.banners.update', $banner) : route('admin.banners.store') }}" method="POST"
        enctype="multipart/form-data" class="form-banner">
        @csrf
        @if (isset($banner))
            @method('PUT')
        @endif
        <div class="form-group">
            <label for="title">Title:</label>
            <input type="text" id="title" name="title" value="{{ old('title', $banner->title ?? '') }}">
        </div>
        <div class="form-group">
            <label for="title">Sub Title:</label>
            <input type="text" id="sub_title" name="sub_title" value="{{ old('sub_title', $banner->sub_title ?? '') }}">
        </div>
        <div class="form-group">
            <label for="order">Order:</label>
            <input type="number" id="order" name="order" value="{{ old('order', $banner->order ?? 0) }}">
        </div>
        <div class="form-group checkbox-group">
            <label for="status">Status:</label>
            <input type="checkbox" id="status" name="status" value="1"
                {{ old('status', $banner->status ?? true) ? 'checked' : '' }}>
            <span>Active</span>
        </div>
        <div class="form-group">
            <label for="image">Banner Image:</label><br>
            @if (isset($banner) && $banner->image)
                <img src="{{ asset('storage/' . $banner->image) }}" width="120" class="banner-preview"><br>
            @endif
            <input type="file" id="image" name="image">
        </div>
        <div class="form-group">
            <label for="description">Description</label>
            <textarea name="description" class="form-control">{{ old('description', $banner->description ?? '') }}</textarea>
        </div>
        <div class="form-group">
            <button type="submit" class="btn-submit">
                Update
            </button>
            <button type="button" class="back btn-secondary"
                onclick="window.location='{{ route('admin.banners.index') }}'">
                Back
            </button>
        </div>
    </form>
@endsection
