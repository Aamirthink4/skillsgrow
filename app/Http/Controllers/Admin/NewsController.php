<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\News;
use Illuminate\Http\Request;

class NewsController extends Controller
{
    public function index()
    {
        $news = News::paginate(10);
        return view('admin.news.index', compact('news'));
    }

    public function create()
    {
        return view('admin.news.create');
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'title' => 'required|unique:news,title',
            'link'  => 'nullable|url',
            'status'=> 'boolean',
        ]);

        $data['status'] = $request->has('status');

        News::create($data);

        return redirect()->route('admin.news.index')
            ->with('success','News created successfully');
    }

    public function edit(News $news)
    {
        return view('admin.news.create', compact('news'));
    }

    public function update(Request $request, News $news)
    {
        $data = $request->validate([
            'title' => 'required|unique:news,title,' . $news->id,
            'link'  => 'nullable|url',
            'status'=> 'boolean',
        ]);

        $data['status'] = $request->has('status');

        $news->update($data);

        return redirect()->route('admin.news.index')
            ->with('success','News updated successfully');
    }

    public function destroy(News $news)
    {
        $news->delete();

        return redirect()->route('admin.news.index')
            ->with('success','News deleted');
    }
}

