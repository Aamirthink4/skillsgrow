@extends('layouts.admin.master')

@section('content')
<form action="{{ isset($batchMonth)
        ? route('admin.batch-months.update', $batchMonth)
        : route('admin.batch-months.store') }}"
    method="POST" class="form-banner">

    @csrf
    @isset($batchMonth) @method('PUT') @endisset

    <div class="form-group">
        <label>Month Name<span style="color:red">*</span></label>
        <input type="text" name="name"
            value="{{ old('name', $batchMonth->name ?? '') }}"
            placeholder="March / April / May" required>
    </div>

    <div class="form-group checkbox-group">
        <label>Status</label>
        <input type="checkbox" name="status" value="1"
            {{ old('status', $batchMonth->status ?? true) ? 'checked' : '' }}>
        <span>Active</span>
    </div>

    <div class="form-group">
        <button class="btn-submit">
            {{ isset($batchMonth) ? 'Update' : 'Create' }}
        </button>

        <button type="button" class="back btn-secondary"
            onclick="window.location='{{ route('admin.batch-months.index') }}'">
            Back
        </button>
    </div>
</form>
@endsection
