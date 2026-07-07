@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <div class="page-header">
        <h1>Website Enquiries</h1>
    </div>

    <div class="search-card mb-4">
        <form method="GET">

            <div class="search-box">

                <input type="text"
                    name="search"
                    placeholder="Search name, email, phone"
                    value="{{ request('search') }}">

                <button type="submit">Search</button>

                <a href="{{ route('admin.enquiries.index') }}" class="reset-btn">
                    Reset
                </a>

            </div>

        </form>
    </div>


    <div class="admin-card">

        <table class="banner-table">

            <thead>
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Course</th>
                    <th>Message</th>
                    <th>Date</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>

                @foreach($enquiries as $enquiry)

                <tr>

                    <td>{{ $loop->iteration }}</td>

                    <td>{{ $enquiry->name }}</td>

                    <td>{{ $enquiry->email }}</td>

                    <td>{{ $enquiry->phone }}</td>

                    <td>{{ $enquiry->course }}</td>

                    <td>{{ $enquiry->message }}</td>

                    <td>{{ $enquiry->created_at->format('d M Y') }}</td>

                    <td class="action-buttons">

                        <form action="{{ route('admin.enquiries.destroy',$enquiry->id) }}"
                            method="POST">

                            @csrf
                            @method('DELETE')

                            <button class="btn-delete"
                                onclick="return confirm('Are you sure to delete this enquiry?')">
                                Delete
                            </button>

                        </form>

                    </td>

                </tr>

                @endforeach

            </tbody>

        </table>


        <div class="mt-4">
            {{ $enquiries->links('vendor.pagination.admin') }}
        </div>

    </div>

</div>

@endsection