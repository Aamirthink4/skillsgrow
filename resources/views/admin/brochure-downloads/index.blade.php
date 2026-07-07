@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <div class="page-header">
        <h1>Brochure Download Leads</h1>
    </div>

    <div class="search-card mb-4">
        <form method="GET">

            <div class="search-box">

                <input type="text"
                    name="search"
                    placeholder="Search name, email, phone"
                    value="{{ request('search') }}">

                <button type="submit">Search</button>

                <a href="{{ route('admin.brochure-download.index') }}" class="reset-btn">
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
                    <th>Address</th>
                    <th>Date</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>

                @foreach($downloads as $key => $download)

                <tr>

                    <td>{{ $loop->iteration }}</td>

                    <td>{{ $download->name }}</td>

                    <td>{{ $download->email }}</td>

                    <td>{{ $download->phone }}</td>

                    <td>{{ $download->address }}</td>

                    <td>{{ $download->created_at->format('d M Y') }}</td>

                    <td class="action-buttons">

                        <form action="{{ route('admin.brochure-download.destroy',$download->id) }}"
                            method="POST">

                            @csrf
                            @method('DELETE')

                            <button class="btn-delete"
                                onclick="return confirm('Are you sure to delete this lead?')">
                                Delete
                            </button>

                        </form>

                    </td>

                </tr>

                @endforeach

            </tbody>

        </table>


        <div class="mt-4">
            {{ $downloads->links('vendor.pagination.admin') }}
        </div>

    </div>

</div>

@endsection