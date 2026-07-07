@extends('layouts.web.master')
@section('meta_title', 'SkillsGrow faculty: Leaders in digital & IT training')
@section('meta_description', 'SkillsGrow faculty bring real-world experience, live projects, and practical insights to every class. Build industry-ready skills today. Start learning')
@section('content')
<!-- 
			=============================================
				Theme Inner Banner
			============================================== 
			-->
<div class="theme-inner-banner">
	<div class="opacity">
		<ul>
			<li><a href="{{ route('home') }}">Home</a></li>
			<li>/</a></li>
			<li>Faculty</li>
		</ul>
		<h1 class="breadcrumb-title">Faculty</h1>
	</div> <!-- /.opacity -->
</div> <!-- /.theme-inner-banner -->



<!-- 
			=============================================
				Blog Grid
			============================================== 
			-->
<!-- 
			=============================================
				Blog Grid
			============================================== 
			-->
<div class="blog-grid section-margin-top placement">
	<div class="container">
		<div class="row">
			<h2>Expert Faculty with Industry Experience</h2>
			<p style="width:100%; margin:auto; margin-bottom:20px; text-align: justify;">Our faculty team is the backbone of our Digital Marketing and IT training programs. Each instructor is a seasoned industry professional with hands-on experience in real-world projects, live campaigns, and modern technologies. They bring practical insights from the field, ensuring students learn not just theory but industry-ready skills.
				Our trainers are certified experts in digital marketing, web development, data analytics, and IT solutions, with years of experience working with leading brands, agencies, and tech companies. Their deep understanding of current industry trends helps students stay ahead in an ever-evolving digital landscape.
				<br><br>
				Beyond teaching, our faculty members act as mentors guiding students through live projects, case studies, and career planning. With personalized attention, doubt-clearing sessions, and continuous performance evaluation, they ensure every student gains confidence and clarity in their learning journey.
				Committed to excellence and student success, our faculty continuously upgrade their skills to match industry standards, helping students become job-ready professionals equipped for high-growth careers in Digital Marketing and IT.
			</p>

			@foreach($faculties as $faculty)


			<div class="col-md-3 col-xs-6">
				<div class="single-blog-grid hover-effect-one">
					<div class="image">
						<img src="{{ asset('storage/' . $faculty->image) }}" alt="skillsgrow-faculty" loading="lazy">
						<div class="title">
							<h5><a href="#">{{ $faculty->name }}</a></h5>
						</div>
					</div> <!-- /.image -->
					<div class="text">
						<h5><a href="#">{{ $faculty->name }}</a> <span>{{ $faculty->profile }}</span></h5>
						<p>Experience: {{ $faculty->experience }}</p>

					</div> <!-- /.text -->
				</div> <!-- /.single-blog-grid -->
			</div> <!-- /.col- -->


			@endforeach























		</div> <!-- /.row -->

	</div> <!-- /.container -->
</div> <!-- /.blog-grid -->

@endsection