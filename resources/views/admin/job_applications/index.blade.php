@extends('layouts.admin.master')

@section('content')

<div class="admin-page">

    <!-- HEADER -->
    <!-- <div class="page-header">
        <div class="page-header" style="display:flex;justify-content:space-between;align-items:center;">
            <h1>Job Applications</h1>

            <a href="{{ route('admin.job.applications.export') }}" class="btn-view">
                Export Excel
            </a>
        </div>
    </div> -->
    <div class="page-header">
        <h1>Job Applications</h1>
        <a href="{{ route('admin.job.applications.export') }}" class="btn btn-add">
            Export Excel
        </a>
    </div>

    <!-- MAIN CARD -->
    <div class="admin-card">

        <table class="banner-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>State</th>
                    <th>District</th>
                    <th>Apply For</th>
                    <th>Experience</th>
                    <th>OTP Verified</th>
                    <th>Resume</th>
                    <th>Applied At</th>
                </tr>
            </thead>

            <tbody>
                @forelse($applications as $index => $app)
                <tr>
                    <td>{{ $applications->firstItem() + $index }}</td>

                    <td>{{ $app->name }}</td>
                    <td>{{ $app->phone }}</td>
                    <td>{{ $app->email ?? '-' }}</td>
                    <td>{{ $app->state }}</td>
                    <td>{{ $app->district }}</td>
                    <td>{{ ucfirst(str_replace('_', ' ', $app->apply_for)) }}</td>
                    <td>{{ $app->experience }}</td>

                    <td>
                        <span class="status {{ $app->otp_verified ? 'active' : 'inactive' }}">
                            {{ $app->otp_verified ? 'Verified' : 'Pending' }}
                        </span>
                    </td>

                    <td>
                        @if ($app->resume)
                        <a href="{{ asset('storage/' . $app->resume) }}" target="_blank" class="btn-view">
                            View
                        </a>
                        @else
                        -
                        @endif
                    </td>

                    <td>{{ $app->created_at?->format('d M Y, h:i A') }}</td>
                </tr>
                @empty
                <tr>
                    <td colspan="9" style="text-align:center;">No job applications found</td>
                </tr>
                @endforelse
            </tbody>
        </table>

        <div class="mt-4">
            {{ $applications->links('vendor.pagination.admin') }}
        </div>

    </div>

</div>
@endsection