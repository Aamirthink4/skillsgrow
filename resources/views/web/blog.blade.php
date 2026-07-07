@extends('layouts.web.master')
@section('meta_title', 'Diploma in digital marketing: Endless career opportunities')
@section('meta_description', 'Advance your career with a Diploma in Digital Marketing. Learn in-demand skills and unlock endless opportunities across industries. Enroll today')
@section('content')

<div class="theme-inner-banner">
	<div class="opacity">
		<ul>
			<li><a href="{{ route('home') }}">Home</a></li>
			<li>/</a></li>
			<li>Blog</li>
		</ul>
		<h1 class="breadcrumb-title">Blog </h1>
		<p style="width:50%; margin-top:20px; color: #ffffff;line-height: 20px; margin-left: auto;
    margin-right: auto;">In today’s tech-driven world, a Diploma in Digital Marketing opens doors to endless career opportunities. With businesses going digital, skilled marketers are in high demand across all industries.</p>
	</div> <!-- /.opacity -->
</div> <!-- /.theme-inner-banner -->



<!-- 
			=============================================
				Blog Grid
			============================================== 
			-->
<div class="blog-grid course-margin-top">
	<div class="container">
		<div class="row">
			@php $i = 1; @endphp
			@foreach($blogs as $blog)
			<div class=" col-md-4 col-sm-12 col-xs-12 " style="margin-bottom:20px;">
				<div class="single-blog-grid hover-effect-one">
					<div class="image" width="370" height="247">
						<img src="{{ asset('storage/' . $blog->image) }}" alt="blog-image" class="img-fluid" loading="lazy">
						<div class="title">
							<h5><a href="{{ route('web.blog-details', $blog->slug) }}">{{ $blog->title }}</a></h5>
							<div class="number">{{ $i++ }}</div>
						</div>
					</div> <!-- /.image -->
					<div class="text">
						<h5><a href="{{ route('web.blog-details', $blog->slug) }}">{{ $blog->title }}</a> <span>{{ \Carbon\Carbon::parse($blog->created_at)->format('j F') }} </span></h5>
						<p>{!! \Illuminate\Support\Str::words($blog->description, 20, '...') !!}</p>
						<div class="blog-btn">
							<a href="{{ route('web.blog-details', $blog->slug) }}">Read More</a>
						</div>
					</div> <!-- /.text -->
				</div> <!-- /.single-blog-grid -->
			</div> <!-- /.col- -->
			@endforeach



		</div> <!-- /.row -->
	</div> <!-- /.container -->
</div> <!-- /.blog-grid -->


@endsection