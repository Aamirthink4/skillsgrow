@extends('layouts.admin.master')

@section('content')
<div class="admin-page">

    <div class="page-header">
        <h1>Batch Months</h1>
        <a href="{{ route('admin.batch-months.create') }}" class="btn-add">Add Month</a>
    </div>

    <div class="admin-card">
        <table class="banner-table">
            <thead>
                <tr>
                    <th>Month Name</th>
                    <th>Status</th>
                    <th width="160">Actions</th>
                </tr>
            </thead>

            <tbody>
                @foreach($months as $month)
                <tr>
                    <td>{{ $month->name }}</td>
                    <td>
                        <span class="status {{ $month->status ? 'active' : 'inactive' }}">
                            {{ $month->status ? 'Active' : 'Inactive' }}
                        </span>
                    </td>
                    <td class="action-buttons">
                        <a href="{{ route('admin.batch-months.edit', $month) }}" class="btn-edit">Edit</a>

                        <form action="{{ route('admin.batch-months.destroy', $month) }}" method="POST" style="display:inline">
                            @csrf @method('DELETE')
                            <button class="btn-delete"
                                onclick="return confirm('Delete this month?')">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>

        {{ $months->links('vendor.pagination.admin') }}
    </div>
</div>
@endsection
