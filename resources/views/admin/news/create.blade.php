@extends('layouts.admin.master')

@section('content')
<form action="{{ isset($news)
        ? route('admin.news.update',$news)
        : route('admin.news.store') }}"
    method="POST" class="form-banner">

    @csrf
    @isset($news) @method('PUT') @endisset

    <div class="form-group">
        <label>News Title <span style="color:red">*</span></label>
        <input type="text"
               name="title"
               value="{{ old('title',$news->title ?? '') }}"
               placeholder="Enter News"
               required>
    </div>

    <div class="form-group">
        <label>News Link (Optional)</label>
        <input type="url"
               name="link"
               value="{{ old('link',$news->link ?? '') }}"
               placeholder="https://example.com">
    </div>

    <div class="form-group checkbox-group">
        <label>Status</label>
        <input type="checkbox"
               name="status"
               value="1"
               {{ old('status',$news->status ?? true) ? 'checked' : '' }}>
        <span>Active</span>
    </div>

    <div class="form-group">
        <button class="btn-submit">
            {{ isset($news) ? 'Update' : 'Create' }}
        </button>

        <button type="button"
                class="back btn-secondary"
                onclick="window.location='{{ route('admin.news.index') }}'">
            Back
        </button>
    </div>

</form>
@endsection
