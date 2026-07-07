@extends('layouts.admin.master')

@section('content')

<div class="banner-page">
    <h1 class="page-title">Download Brochure</h1>

    <form action="{{ route('admin.brochures.store') }}"
          method="POST"
          enctype="multipart/form-data"
          class="form-banner">

        @csrf

        <div class="form-group">
            <label>Title</label>
            <input type="text" name="title"
                value="{{ old('title',$brochure->title ?? '') }}">
        </div>

        <div class="form-group">
            <label>Upload Brochure (PDF)*</label><br>

            @if(isset($brochure) && $brochure->file)
                <a href="{{ asset('storage/'.$brochure->file) }}"
                   target="_blank" class="btn-edit">
                   View Current Brochure
                </a><br><br>
            @endif

            <input type="file" name="file" accept="application/pdf">
        </div>

        <div class="form-group checkbox-group">
            <label>Status</label>
            <input type="checkbox" name="status" value="1"
                {{ old('status',$brochure->status ?? true) ? 'checked':'' }}>
            Active
        </div>

        <button type="submit" class="btn-submit">
            Save Brochure
        </button>

    </form>
</div>

@endsection