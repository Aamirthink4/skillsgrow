@extends('layouts.admin.master')

@section('content')
<style>
.pagination {
    display: flex !important;
    justify-content: center !important;
    gap: 6px !important;
    margin-top: 20px !important;
}

.pagination .page-item {
    list-style: none !important;
}

.pagination .page-link {
    min-width: 36px !important;
    height: 36px !important;
    padding: 0 12px !important;
    display: flex !important;
    align-items: center !important;
    justify-content: center !important;
    border-radius: 6px !important;
    border: 1px solid #d0d7de !important;
    color: #0b74de !important;
    font-size: 14px !important;
    background-color: #fff !important;
    text-decoration: none !important;
}

.pagination .page-link:hover {
    background-color: #0b74de !important;
    color: #fff !important;
    border-color: #0b74de !important;
}

.pagination .page-item.active .page-link {
    background-color: #0b74de !important;
    color: #fff !important;
    border-color: #0b74de !important;
    font-weight: 600 !important;
}

.pagination .page-item.disabled .page-link {
    color: #aaa !important;
    background-color: #f5f5f5 !important;
    border-color: #ddd !important;
    pointer-events: none !important;
}


</style>
    <div class="admin-page">

        <!-- HEADER -->
        <div class="page-header">
            <h1>Enquiry Details</h1>
            <a href="{{ route('admin.contact-us.export') }}" class="btn btn-add">
                Export Excel
            </a>
        </div>


        <!-- MAIN CARD -->
        <div class="admin-card">

            <table class="banner-table">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Message</th>
                    </tr>
                </thead>

                <tbody>
                    @foreach ($details as $index => $value)
                        <tr>
                            <td>{{ $value->name }}</td>
                            <td>{{ $value->email }}</td>
                            <td>{{ $value->phone }}</td>
                            <td>{{ $value->message }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>

            <div class="mt-4">
                {{ $details->links('vendor.pagination.admin') }}
            </div>

        </div>

    </div>
@endsection
