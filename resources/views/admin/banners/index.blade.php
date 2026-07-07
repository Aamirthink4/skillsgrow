@extends('layouts.admin.master')
@section('content')
    <div class="banner-page">
        <h1 class="page-title">Banners</h1>
        <a href="{{ route('admin.banners.create') }}" class="btn-add">Add New Banner</a>
        <table class="banner-table">
            <thead>
                <tr>
                    <th>Order</th>
                    <th>Title</th>
                    <th>Sub Title</th>
                    <th>Image</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($banners as $banner)
                    <tr>
                        <td>{{ $banner->order }}</td>
                        <td>{{ $banner->title }}</td>
                        <td>{{ $banner->sub_title }}</td>
                        <td><img src="{{ asset('storage/' . $banner->image) }}" width="100" class="banner-image"></td>
                        <td>
                            <span class="status {{ $banner->status ? 'active' : 'inactive' }}">
                                {{ $banner->status ? 'Active' : 'Inactive' }}
                            </span>
                        </td>
                        <td class="action-buttons">
                            <a href="{{ route('admin.banners.edit', $banner) }}" class="btn-edit">Edit</a>
                            <form action="{{ route('admin.banners.destroy', $banner) }}" method="POST"
                                style="display:inline;">
                                @csrf @method('DELETE')
                                <button class="btn-delete" onclick="return confirm('Delete this banner?')">Delete</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
@endsection
