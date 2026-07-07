@extends('layouts.web.master')
@section('content')
@section('meta_title', $blogs->meta_title ?? $blogs->meta_title)
@section('meta_description', $blogs->meta_description ?? $blogs->meta_description)

<div class="theme-inner-banner">
	<div class="opacity">
		<ul>
			<li><a href="{{ route('home') }}">Home</a></li>
			<li>/</a></li>
			<li>Blog</li>
		</ul>
		<h1 class="breadcrumb-title">Blog details</h1>
	</div> <!-- /.opacity -->
</div> <!-- /.theme-inner-banner -->



<!-- 
			=============================================
				Blog Details
			============================================== 
			-->
<div class="blog-list course-margin-top " style="margin-bottom: 50px;">
	<div class="container">
		<div class="row">
			<div class="col-lg-12 col-md-12 col-xs-12 blog-details-content cus-blog-details-content">
				<div class="single-blog-list">
					<!-- <div class="image"><img src="images/blog/10.jpg" alt="blog-image" loading="lazy"></div> -->
					<!-- <ul class="post-info">
									<li>20 March 2017</li>
									<li>By Admin R</li>
									<li>in English</li>
								</ul> -->
					<h2>{{ $blogs->title }} </h2>
					<p></p>
					<figure><img width="1145" height="378"
							src="{{ asset('storage/' . $blogs->image) }}"
							alt="blog-image"
							sizes="(max-width: 1024px) 100vw, 1024px" loading="lazy"></figure>
					<p>{!! $blogs->description !!} </p>









				</div> <!-- /.blog-list-content -->

				<!-- ************************ Theme Sidebar *************************** -->

			</div> <!-- /.row -->
		</div> <!-- /.container -->
	</div> <!-- /.blog-list -->

	@endsection