@extends('layouts.admin.master')

@section('content')

<form action="{{ isset($webinar)
        ? route('admin.webinars.update',$webinar)
        : route('admin.webinars.store') }}"
      method="POST">

    @csrf
    @if(isset($webinar)) @method('PUT') @endif

    <input type="text" name="registration_id"
        placeholder="Registration ID"
        value="{{ old('registration_id',$webinar->registration_id ?? '') }}"
        required>

    <input type="text" name="name"
        placeholder="Name"
        value="{{ old('name',$webinar->name ?? '') }}"
        required>

    <input type="email" name="email"
        placeholder="Email"
        value="{{ old('email',$webinar->email ?? '') }}"
        required>

    <input type="text" name="phone"
        placeholder="Phone"
        value="{{ old('phone',$webinar->phone ?? '') }}"
        required>

    <input type="text" name="course"
        placeholder="Course"
        value="{{ old('course',$webinar->course ?? '') }}"
        required>

    <input type="text" name="address"
        placeholder="Address"
        value="{{ old('address',$webinar->address ?? '') }}">

    <input type="number" name="amount"
        placeholder="Amount"
        value="{{ old('amount',$webinar->amount ?? '') }}"
        required>

    <select name="payment_status">
        <option value="pending"
            {{ old('payment_status',$webinar->payment_status ?? '')=='pending'?'selected':'' }}>
            Pending
        </option>

        <option value="paid"
            {{ old('payment_status',$webinar->payment_status ?? '')=='paid'?'selected':'' }}>
            Paid
        </option>

        <option value="failed"
            {{ old('payment_status',$webinar->payment_status ?? '')=='failed'?'selected':'' }}>
            Failed
        </option>
    </select>

    <button type="submit">
        {{ isset($webinar) ? 'Update' : 'Create' }}
    </button>

</form>

@endsection
