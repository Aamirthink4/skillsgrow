@extends('layouts.admin.master')

@section('content')
<div class="admin-page">

    <!-- HEADER -->
    <div class="page-header">
        <h1>Apply Now Details</h1>
        <a href="{{ route('admin.apply-now.export') }}" class="btn btn-add">
            Export Excel
        </a>
    </div>
   <div class="search-card mb-4">
    <form method="GET">
        <div class="search-box">
            <input type="text" name="search"
                placeholder="Search candidate, course, phone, email, order_id, batch Name"
                value="{{ request('search') }}">

            <button type="submit">Search</button>

            <a href="{{ route('admin.apply-now-details.index') }}" class="reset-btn">
                Reset
            </a>
        </div>
    </form>
</div>


    <!-- MAIN CARD -->
    <div class="admin-card">

        <table class="banner-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Order ID</th>
                    <th>course</th>
                    <th>occupation</th>
                    <th>candidate name</th>
                    <th>phone</th>
                    <th>email</th>
                    <th>Batch Name</th>
                    <th>Batch Time</th>
                    <th>Batch Location</th>
                    <th>Payment Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
                @foreach ($details as $index => $value)
                <tr>
                    <td>{{ $details->firstItem() + $index }}</td>
                    <td>{{ $value->order_id }}</td>
                    <td>{{ $value->course }}</td>
                    <td>{{ $value->occupation }}</td>
                    <td>{{ $value->candidate_name }}</td>
                    <td>{{ $value->phone }}</td>
                    <td>{{ $value->email }}</td>
                    <td>{{ $value->batch->batch_name }}</td>
                    <td>{{ $value->batch->timing }}</td>
                    <td>
                        @php
                        $ids = is_array($value->batch_location)
                        ? $value->batch_location
                        : json_decode($value->batch_location, true);
                        @endphp

                        @if(!empty($ids))
                        {{ collect($ids)->map(fn($id) => $allLocations[$id] ?? null)->filter()->implode(', ') }}
                        @else
                        -
                        @endif
                    </td>


                    <td>{{ $value->payment_status }}</td>
                    <td class="action-buttons">

                        <form action="{{ route('admin.apply-now.destroy', $value->id) }}" method="POST" style="display:inline">
                            @csrf @method('DELETE')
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

        <div class="mt-4">
            {{ $details->links('vendor.pagination.admin')}}
        </div>

    </div>

</div>
@endsection