@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <div class="page-header">
        <h1>Hire Staff Requests</h1>
        <a href="{{ route('admin.hire.staff.requests.export') }}" class="btn btn-add">
            Export Excel
        </a>
    </div>

    <div class="admin-card">

        <table class="banner-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Company</th>
                    <th>Contact</th>
                    <th>Mobile</th>
                    <th>Email</th>
                    <th>Address</th>
                    <th>State</th>
                    <th>District</th>
                    <th>Hiring For</th>
                    <th>Experience</th>
                    <th>Openings</th>
                    <th>Submitted</th>
                </tr>
            </thead>

            <tbody>
                @forelse($requests as $index => $r)
                <tr>
                    <td>{{ $requests->firstItem() + $index }}</td>
                    <td>{{ $r->company_name }}</td>
                    <td>{{ $r->contact_person }}</td>
                    <td>{{ $r->mobile }}</td>
                    <td>{{ $r->email ?? '-' }}</td>
                    <td>{{ $r->address }}</td>
                    <td>{{ $r->state }}</td>
                    <td>{{ $r->district }}</td>
                    <td>{{ ucfirst(str_replace('_',' ', $r->hiring_for)) }}</td>
                    <td>{{ $r->experience }}</td>
                    <td>{{ $r->openings }}</td>
                    <td>{{ $r->created_at?->format('d M Y, h:i A') }}</td>
                </tr>
                @empty
                <tr>
                    <td colspan="11" style="text-align:center;">
                        No hire staff requests found
                    </td>
                </tr>
                @endforelse
            </tbody>
        </table>

        <div class="mt-4">
            {{ $requests->links('vendor.pagination.admin') }}
        </div>

    </div>
</div>

@endsection