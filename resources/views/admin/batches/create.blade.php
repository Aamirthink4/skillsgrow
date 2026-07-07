@extends('layouts.admin.master')
@section('content')
    <form action="{{ isset($batch) ? route('admin.batches.update', $batch) : route('admin.batches.store') }}" method="POST"
        enctype="multipart/form-data" class="form-banner">
        @csrf
        @if (isset($batch))
            @method('PUT')
        @endif
        <input type="hidden" name="page" value="{{ request('page') }}">

        <div class="form-group">
            <label for="batch_name">Batch Name:<span style="color:red">*</span></label>
                <input type="text" name="batch_name" id="batch_name" value="{{ old('batch_name', $batch->batch_name ?? '') }}"  required><br>
        </div>
         <div class="form-group">
            <label for="course">Course:<span style="color:red">*</span></label>
            <select name="course"  required class="form-control">
                <option value="">Select</option>
                <option value="Digital Marketing" {{ old('course', $batch->course ?? '') == 'Digital Marketing' ? 'selected' : '' }}>Digital Marketing</option>
                <option value="Information Technology" {{ old('course', $batch->course ?? '') == 'Information Technology' ? 'selected' : '' }}>Information Technology (IT)</option>
             </select>
        </div>
        <div class="form-group">
            <label>Batch Month:<span style="color:red">*</span></label>
            <select name="batch_month" class="form-control" required>
                <option value="">Select Month</option>
                @foreach($months as $month)
                    <option value="{{ $month->name }}"
                        {{ old('batch_month', $batch->batch_month ?? '') == $month->name ? 'selected' : '' }}>
                        {{ $month->name }}
                    </option>
                @endforeach
            </select>
        </div>

        <div class="form-group">
            <label for="start_date">Start Date:<span style="color:red">*</span></label>
            <input type="date" class="form-control" name="start_date" id="start_date" value="{{ old('start_date', $batch->start_date ?? '') }}" required>
        </div>
          <div class="form-group">
            <label for="days">Days:<span style="color:red">*</span></label>
                <input type="text" name="days" id="days" value="{{ old('days', $batch->days ?? '') }}"  required><br>
        </div>
         <div class="form-group">
            <label for="timing">Timing:<span style="color:red">*</span></label>
                <input type="text" name="timing" id="timing" value="{{ old('timing', $batch->timing ?? '') }}"  required><br>
        </div>
        <div class="form-group">
            <label for="capacity">Capacity:<span style="color:red">*</span></label>
            <input type="number" id="capacity" name="capacity" value="{{ old('capacity', $batch->capacity ?? 0) }}" required>
        </div>
        
        <div class="form-group checkbox-group">
            <label for="status">Status:</label>
            <input type="checkbox" id="status" name="status" value="1"
                {{ old('status', $batch->status ?? true) ? 'checked' : '' }}>
            <span>Active</span>
        </div>
       

        <div class="form-group">
            <button type="submit" class="btn-submit">
            {{ isset($batch) ? 'Update' : 'Create' }}
            </button>
            <button type="button" class="back btn-secondary"
                onclick="window.location='{{ route('admin.batches.index') }}'">
                Back
            </button>
        </div>
    </form>
@endsection