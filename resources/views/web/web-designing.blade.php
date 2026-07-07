@extends('layouts.web.master')
@section('meta_title', 'A Top Institute: Become a master web designer in 6 months')
@section('meta_description', 'Become a master web designer in 6 months! Learn modern tools, build professional websites from scratch, and kickstart your career. Enroll at top institute now')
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
			<li>Web Designing</li>
		</ul>
		<h1 class="breadcrumb-title">Web Designing</h1>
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

								Web Designer
							</li>
							<li>

								UI/UX Designer
							</li>
							<li>

								Front-End Developer
							</li>
							<li>

								HTML / CSS Developer
							</li>
							<li>

								Junior Web Developer
							</li>
							<li>

								Freelancer or Web Design Consultant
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
							<li>Web design fundamentals and layout principles</li>
							<li>HTML5 for structuring modern websites</li>
							<li>CSS3 for styling, layouts, animations, and responsiveness</li>
							<li>Bootstrap and modern CSS frameworks</li>
							<li>Responsive web design (mobile-first approach)</li>
							<li>Basic JavaScript for interactive web pages</li>
							<li>UI/UX design principles and user experience optimization</li>
							<li>Wireframing and prototyping using Figma / Adobe XD</li>
							<li>Design tools: Photoshop, Illustrator (basics)</li>
							<li>Cross-browser compatibility and performance optimization</li>
							<li>SEO-friendly website structure and best practices</li>
							<li>Website hosting, domain setup, and deployment</li>
							<li>Website maintenance and optimization techniques</li>
							<li>Portfolio development with real-world projects</li>
							<li>Live projects and practical assignments</li>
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