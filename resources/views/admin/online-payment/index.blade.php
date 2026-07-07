@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <!-- HEADER -->
    <div class="page-header">
        <h1>Online Payment Details</h1>
        <a href="{{ route('admin.online-payment.export') }}" class="btn btn-add">
            Export Excel
        </a>
    </div>


    <!-- MAIN CARD -->
    <div class="admin-card">
    <!-- Search Bar -->
        <div class="search-box">
            <form method="GET" action="{{ route('admin.online-payment-details.index') }}">
                <input type="text"
                    name="search"
                    value="{{ request('search') }}"
                    placeholder="Search Order ID, Course, Name, Phone, Email">

                <button type="submit" class="btn-search">Search</button>

                <a href="{{ route('admin.online-payment-details.index') }}" class="btn-reset">
                    Reset
                </a>
            </form>
        </div>
        <table class="banner-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Order ID</th>
                    <th>course</th>
                    <th>Amount</th>
                    <th>candidate name</th>
                    <th>phone</th>
                    <th>email</th>
                    <th>Payment Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
                @foreach($details as $index => $value)
                <tr>
                    <td>{{ $details->firstItem() + $index }}</td>
                    <td>{{$value->order_id}}</td>
                    <td>{{ $value->course }}</td>
                    <td>{{ $value->amount }}</td>
                    <td>{{ $value->name }}</td>
                    <td>{{ $value->phone }}</td>
                    <td>{{ $value->email }}</td>
                    <td>{{ $value->payment_status }}</td>
                    <td class="action-buttons">
                        <form action="{{ route('admin.online-payment.destroy', $value->id) }}"
                            method="POST"
                            style="display:inline">

                            @csrf
                            @method('DELETE')

                            <button class="btn-delete"
                                onclick="return confirm('Are you sure you want to delete this record?')">
                                Delete
                            </button>

                        </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>

        <div class="d-flex justify-content-center mt-3">
            {{ $details->links('vendor.pagination.admin') }}


        </div>

    </div>

</div>

@endsection