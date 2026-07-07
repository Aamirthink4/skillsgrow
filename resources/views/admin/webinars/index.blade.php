@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <div class="page-header">
        <h1>Webinars</h1>
        <a href="{{ route('admin.webinars.export') }}" class="btn-add">
            Export Excel
        </a>
    </div>

    <div class="admin-card">
        <table class="banner-table">
            <thead>
                <tr>
                    <th>Reg ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Course</th>
                    <!-- <th>Amount</th> -->
                    <!-- <th>Status</th> -->
                    <!-- <th>Action</th> -->
                </tr>
            </thead>

            <tbody>
                @foreach($webinars as $webinar)
                <tr>
                    <td>{{ $webinar->order_id }}</td>
                    <td>{{ $webinar->name }}</td>
                    <td>{{ $webinar->email }}</td>
                    <td>{{ $webinar->phone }}</td>
                    <td>{{ $webinar->course }}</td>
                    <!-- <td>₹{{ $webinar->amount }}</td> -->
                    <!-- <td>
                        {{ ucfirst($webinar->payment_status) }}
                    </td> -->
                    <!-- <td>
                            <a href="{{ route('admin.webinars.edit',$webinar->id) }}" class="btn-edit">Edit</a>

                            <form action="{{ route('admin.webinars.destroy',$webinar->id) }}"
                                  method="POST" style="display:inline;">
                                @csrf
                                @method('DELETE')
                                <button class="btn-delete">Delete</button>
                            </form>
                        </td> -->
                </tr>
                @endforeach
            </tbody>
        </table>

        {{ $webinars->links() }}

    </div>

</div>

@endsection