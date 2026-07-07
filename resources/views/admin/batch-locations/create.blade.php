@extends('layouts.admin.master')

@section('content')
<form action="{{ isset($batchLocation)
        ? route('admin.batch-locations.update', $batchLocation)
        : route('admin.batch-locations.store') }}"
    method="POST" class="form-banner">

    @csrf
    @isset($batchLocation) @method('PUT') @endisset

    <div class="form-group">
        <label>Location Name <span style="color:red">*</span></label>
        <input type="text" name="name"
            value="{{ old('name', $batchLocation->name ?? '') }}"
            placeholder="" required>
    </div>

    <div class="form-group">
        <label>Address <span style="color:red">*</span></label>
        <input type="text" name="address"
            value="{{ old('address', $batchLocation->address ?? '') }}"
            placeholder="" required>
    </div>

    <div class="form-group checkbox-group">
        <label>Status</label>
        <input type="checkbox" name="status" value="1"
            {{ old('status', $batchLocation->status ?? true) ? 'checked' : '' }}>
        <span>Active</span>
    </div>

    <div class="form-group">
        <button class="btn-submit">
            {{ isset($batchLocation) ? 'Update' : 'Create' }}
        </button>

        <button type="button" class="back btn-secondary"
            onclick="window.location='{{ route('admin.batch-locations.index') }}'">
            Back
        </button>
    </div>
</form>
@endsection
