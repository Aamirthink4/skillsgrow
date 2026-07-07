@extends('layouts.admin.master')

@section('content')
<div class="admin-page">

    <div class="page-header">
        <h1>News</h1>
        <a href="{{ route('admin.news.create') }}" class="btn-add">Add News</a>
    </div>

    <div class="admin-card">
        <table class="banner-table">
            <thead>
                <tr>
                    <th>Title</th>
                    <th>Link</th>
                    <th>Status</th>
                    <th width="160">Actions</th>
                </tr>
            </thead>

            <tbody>
                @foreach($news as $item)
                <tr>
                    <td>{{ $item->title }}</td>

                    <td>
                        @if($item->link)
                            <a href="{{ $item->link }}" target="_blank">View</a>
                        @else
                            —
                        @endif
                    </td>

                    <td>
                        <span class="status {{ $item->status ? 'active' : 'inactive' }}">
                            {{ $item->status ? 'Active' : 'Inactive' }}
                        </span>
                    </td>

                    <td class="action-buttons">
                        <a href="{{ route('admin.news.edit',$item) }}"
                           class="btn-edit">Edit</a>

                        <form action="{{ route('admin.news.destroy',$item) }}"
                              method="POST"
                              style="display:inline">
                            @csrf @method('DELETE')

                            <button class="btn-delete"
                                onclick="return confirm('Delete this news?')">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>

        {{ $news->links('vendor.pagination.admin') }}
    </div>

</div>
@endsection
