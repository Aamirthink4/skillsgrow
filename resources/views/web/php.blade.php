@extends('layouts.web.master')
@section('meta_title', 'PHP Development: 6-Month Career-Building Programme')
@section('meta_description', 'Learn IT and PHP development from industry professionals at a top institute. Short-term courses enhance practical skills and boost your career. Enroll today')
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
			<li>PHP</li>
		</ul>
		<h1 class="breadcrumb-title">PHP</h1>
	</div> <!-- /.opacity -->
</div> <!-- /.theme-inner-banner -->

<!-- 
=============================================
Course Details
============================================== 
-->
<div class="course-details course-margin-top ">
	<div class="container">
		<div class="row">
			<div class="inner-wrapper">
				<div class="course-details-content cus">
					<h2 class="" style="margin-bottom: 10px;"> {{ $course->title }}</h2>
					<div class="box_content">
						<div class="common_box">
							<img src="{{ asset('assets/images/hourglass.png') }}" alt="course-duration" width="80" height="80" loading="lazy">
							<div class="text">
								<p>Duration: 6 Months</p>
							</div>
						</div>
						<div class="common_box">
							<img src="{{ asset('assets/images/online-learning.png') }}" alt="live-class" width="80" height="80" loading="lazy">
							<div class="text">
								<p>Study + Live Projects + Case Studies</p>
							</div>
						</div>
						<div class="common_box">
							<img src="{{ asset('assets/images/project-management.png') }}" alt="job-assistance" width="80" height="80" loading="lazy">
							<div class="text">
								<p>100% Job Assistance</p>
							</div>
						</div>
						<div class="common_box">
							<img src="{{ asset('assets/images/educational-grant.png') }}" alt="course-fee" width="80" height="80" loading="lazy">
							<div class="text">
								<p>
								<div class="course-fee-box">
									<p>Course Fee: <span class="discounted-price">₹40,000</span></p>
									<!-- <p class="discount-info">Now Only:<span class="discounted-price">
											₹40,000</span></p> -->
									<!-- <p><span class=" btm-discount discount">50% OFF</span></p> -->
								</div>
								</p>
							</div>
						</div>
					</div>
					<div class="course-description">
						<p>{!! $course->description !!}</p>
						<h3 style="margin-bottom: 10px;">Career Opportunities:</h3>
						<ul class="custom-dis">
							<li>

								PHP Developer
							</li>
							<li>

								Backend Developer
							</li>
							<li>

								Web Application Developer
							</li>
							<li>

								Junior Full Stack Developer
							</li>
							<li>

								Laravel Developer
							</li>
							<li>

								Freelancer or PHP Consultant
							</li>
						</ul>

						<!-- <div class="tags-side">
<ul>
<li>
<a href="#">Tags</a>

</li>
<li>
<a href="#">Business</a>
</li>
</ul>
</div> -->

					</div> <!-- /.course-description -->

					<!-- <div class="sidebar-widget sidebar-list">
<h3>This Course Includes</h3>
<ul style="list-style:disc;margin-top:20px;">
<li>Website creation</li>
<li>Design and creative fundamentals – using various design tools and software</li>
<li>Advanced SEO, SEM, SMM – for increasing website ranking and visibility</li>
<li>Advanced influencer marketing, WhatsApp marketing, email marketing</li>
<li>Social media optimization</li>
<li>Advanced content creation strategies and different formats</li>
<li>Content marketing advanced level</li>
<li>App store optimization (ASO)</li>
<li>E-commerce marketing</li>
<li>Google Analytics 4 (GA 4) and performance metrics</li>
<li>Developing and executing digital marketing strategies</li>
<li>Basics and advanced YouTube marketing</li>
<li>Online Reputation Management (ORM)</li>
<li>Conversion rate optimization (CRO) – for optimizing landing pages and increasing
conversion rates</li>
<li>Use of AI in digital marketing – using generative AI and prompts effectively</li>
<li>Live projects</li>
</ul>
</div> -->

					<!-- <div class="tags-side">
<ul>
<li>
<a href="#" class="tag-color" >Tags:</a>

</li>
<li>
<a href="#">Business</a>
</li>
</ul>
</div> -->

					<!-- <div class="social-links">
<ul class="social-icon">
								    									<li><a href="https://www.facebook.com/profile.php?id=61578467524641" target="_blank" class="tran3s facebook"><i class="fa fa-facebook" aria-hidden="true"></i></a>
									</li>
																			<li><a href="https://www.instagram.com/skillsgrowofficial/" target="_blank" class="tran3s instagram"><i class="fa fa-instagram" aria-hidden="true"></i></a>
									</li>
																		<li><a href="https://www.youtube.com/@skillsgrow_official" target="_blank" class="tran3s"><i class="fa fa-youtube" aria-hidden="true"></i></a>
									</li>
																		<li><a href="https://x.com/skillsgrow_" target="_blank" class="tran3s"><i class="fa fa-twitter" aria-hidden="true"></i></a>
									</li>
																											<li><a href="https://www.linkedin.com/company/skillsgrowofficial/?viewAsMember=true" target="_blank" class="tran3s"><i class="fa fa-linkedin" aria-hidden="true"></i></a></li>
																	</ul>
</div> -->
				</div>
				<div class="sidebar-outer">
					<div class="sidebar-widget sidebar-list">
						<h3>This Course Includes</h3>
						<ul style="list-style:disc;margin-top:20px;">
							<li>Introduction to web technologies and backend concepts</li>
							<li>PHP fundamentals and syntax</li>
							<li>Variables, data types, operators, and control structures</li>
							<li>Functions, arrays, and string handling</li>
							<li>Form handling and server-side validation</li>
							<li>PHP with MySQL database integration</li>
							<li>CRUD operations and database management</li>
							<li>Session handling, cookies, and user authentication</li>
							<li>Error handling and debugging techniques</li>
							<li>Object-Oriented Programming (OOP) in PHP</li>
							<li>MVC architecture concepts</li>
							<li>Introduction to Laravel framework</li>
							<li>API integration and data processing</li>
							<li>Security best practices in PHP applications</li>
							<li>Live projects and real-world application development</li>
						</ul>
					</div>
				</div>


			</div>

			<!-- ************************ Theme Sidebar *************************** -->

		</div>
		<!-- /.row -->
	</div> <!-- /.container -->
</div> <!-- /.course-details -->
@endsection