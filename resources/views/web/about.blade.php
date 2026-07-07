@extends('layouts.web.master')
@section('meta_title', 'Empower your career with SkillsGrow training')
@section('meta_description', 'Empower your career with SkillsGrow! Learn industry-relevant skills in digital marketing with trusted courses and brighten your career. Enroll today')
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
			<li>About</li>
		</ul>
		<h1 class="breadcrumb-title">About Us</h1>
	</div> <!-- /.opacity -->
</div> <!-- /.theme-inner-banner -->




<!-- 
			=============================================
				Our Feature Course
			============================================== 
			-->
<div class="our-feature-course-one section-margin-top style-two">
	<div class="container">
		<div class="row">
			<div class="col-md-4 col-sm-6 col-xs-12">
				<div class="feature-block hover-effect-one">
					<div class="image">
						<img src="{{ asset('assets/images/course/7.webp') }}" alt="deep-learning-course" loading="lazy">
						<div class="title">
							<h5><a href="#">Deep Learning</a></h5>
							<div class="number">01</div>
						</div>
					</div> <!-- /.image -->
					<div class="wrapper">
						<div class="icon"><i class="flaticon-exam"></i></div>
						<h5><a href="#">Deep Learning</a></h5>
						<p>Get an introductory experience into digital marketing training, helping you build a
							foundation.</p>
					</div>
				</div> <!-- /.feature-block -->
			</div> <!-- /.col- -->
			<div class="col-md-4 col-sm-6 col-xs-12">
				<div class="feature-block hover-effect-one">
					<div class="image">
						<img src="{{ asset('assets/images/course/8.webp') }}" alt="learning-course" loading="lazy">
						<div class="title">
							<h5><a href="#">Learning Courses</a></h5>
							<div class="number">02</div>
						</div>
					</div> <!-- /.image -->
					<div class="wrapper">
						<div class="icon"><i class="flaticon-book4"></i></div>
						<h5><a href="#">Learning Courses</a></h5>
						<p>Our updated digital marketing curriculum offers strong opportunities for students to
							explore real-world relevance.</p>
					</div>
				</div> <!-- /.feature-block -->
			</div> <!-- /.col- -->
			<div class="col-md-4 hidden-sm col-xs-12">
				<div class="feature-block hover-effect-one">
					<div class="image">
						<img src="{{ asset('assets/images/course/9.webp') }}" alt="study-coaching" loading="lazy">
						<div class="title">
							<h5><a href="#">Study Coaching</a></h5>
							<div class="number">03</div>
						</div>
					</div> <!-- /.image -->
					<div class="wrapper">
						<div class="icon"><i class="flaticon-book3"></i></div>
						<h5><a href="#">Study Coaching</a></h5>
						<p>From rapid industry shifts to unexpected digital challenges, our expert coaching
							guides you through every situation to ensure steady learning and growth.</p>
					</div>
				</div> <!-- /.feature-block -->
			</div> <!-- /.col- -->
		</div> <!-- /.row -->
	</div> <!-- /.container -->
</div> <!-- /.our-feature-course-one -->




<!-- 
			=============================================
				Our History
			============================================== 
			-->
<div class="our-history section-margin-top">
	<div class="container">
		<div class="row">
			@foreach ($aboutEdu as $item)
			<div class="col-md-7 col-xs-12 side-img">
				<div class="text">
					<h2>{{ $item->title }}</h2>
					<p>{!! $item->description !!}</p>
				</div> <!-- /.text -->
			</div> <!-- /.col- -->
			<div class="col-md-5 col-xs-12  ">
				<div class="side-img">
					<img src="{{ asset('storage/' . $item->image) }}" alt="about-skillsgrow" class="img-fluid" width="682" height="416" loading="lazy">
				</div>
			</div>
			@endforeach
		</div> <!-- /.row -->

		<div class="row" style="margin-top:35px;">
			@foreach ($aboutWhy as $item)
			<div class="col-md-5 col-xs-12 side-img img-fluid"><img src="{{ asset('storage/' . $item->image) }}" alt="why-choose-skillsgrow" class="img-fluid" loading="lazy"></div>
			<div class="col-md-7 col-xs-12">
				<div class="text">
					<h3>{{ $item->title }}</h3>
					<p>{!! $item->description !!}</p>

					<!-- <ul class="clearfix">
								<li><i class="flaticon-book2"></i>
									<h6>Future growth of the business</h6>
								</li>
								<li><i class="flaticon-book3"> </i>
									<h6>Coaching skills for real workshops</h6>
								</li>
							</ul> -->
				</div> <!-- /.text -->
			</div> <!-- /.col- -->
			@endforeach
		</div> <!-- /.row -->

		<div class="row our-goal">
			<div class="col-sm-6 col-xs-12 our-wrap">
				<h4>Our Mission</h4>
				<p>Our mission is to empower learners with practical, industry-focused digital marketing skills
					that help them grow in their careers and confidently navigate the fast-changing digital
					world. We aim to provide quality training, personalized guidance, and real project exposure
					to build job-ready professionals.</p>

			</div>
			<div class="col-sm-6 col-xs-12 our-wrap">
				<h4>Our Vision</h4>
				<p>Our vision is to become a leading digital marketing institute known for excellence,
					innovation, and career-driven education. We strive to create a learning ecosystem where
					students continuously evolve, stay ahead of digital trends, and achieve long-term success.
					We aim to shape future experts who inspire growth in the digital industry.</p>

			</div>
		</div> <!-- /.our-goal -->

		<div class="our-analytics">
			<div class="row">
				<div class="col-xs-4">
					<div class="analytics-chart">
						<div class="piechart" data-border-color="#11246B" data-value=".77">
							<span>.77</span>
						</div>
						<h5>Happy Students</h5>
					</div> <!-- /.analytics-chart -->
				</div> <!-- /.col- -->
				<div class="col-xs-4">
					<div class="analytics-chart">
						<div class="piechart" data-border-color="#11246B" data-value=".99">
							<span>.99</span>
						</div>
						<h5>Success in Courses</h5>
					</div> <!-- /.analytics-chart -->
				</div> <!-- /.col- -->
				<div class="col-xs-4">
					<div class="analytics-chart">
						<div class="piechart" data-border-color="#11246B" data-value=".90">
							<span>.90</span>
						</div>
						<h5>Graduates Students</h5>
					</div> <!-- /.analytics-chart -->
				</div> <!-- /.col- -->
			</div> <!-- /.row -->
		</div> <!-- /.our-analytics -->
	</div> <!-- /.container -->
</div> <!-- /.our-history -->


<!-- 
			=============================================
				Short Banner Two
			============================================== 
			-->
<div class="short-banner-two bg-two">
	<div class="opacity color-two">
		<div class="container">
			<h6>Over 2 years of experience we'll ensure you get the best guidance <br>Best education with the
				best professionals.</h6>
			<a href="{{ route('web.contact') }}" class="wow fadeInLeft animated theme-solid-button cus-btn-about">Contact Us</a>
			<a href="{{ route('web.contact') }}" class="wow fadeInRight animated theme-line-button">Get Free Quote</a>
		</div>
	</div>
</div> <!-- /.short-banner-two -->

<!-- 
			=============================================
				Online Course Search
			============================================== 
			-->
<div class="course-search-form shape-style counters-section">
	<div class="container">
		<div class="counters-wrapper">

			<div class="counter-box">
				<h2><span class="counter-number" data-target="2">0</span><span class="plus">+</span></h2>
				<p class="counter-label">Years Of Experience</p>
			</div>

			<div class="counter-box">
				<h2><span class="counter-number" data-target="50">0</span><span class="plus">+</span></h2>
				<p class="counter-label">Expert Mentors</p>
			</div>

			<div class="counter-box">
				<h2><span class="counter-number" data-target="100">0</span><span class="plus">+</span></h2>
				<p class="counter-label">Placement</p>
			</div>

			<div class="counter-box">
				<h2><span class="counter-number" data-target="70">0</span><span class="plus">+</span></h2>
				<p class="counter-label">Courses</p>
			</div>

		</div>
	</div>
</div> <!-- /.course-search-form -->

@endsection