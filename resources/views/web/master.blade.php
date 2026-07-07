@extends('layouts.web.master')
@section('meta_title', 'Become a digital marketing expert with a 6-month course')
@section('meta_description', 'Become a digital marketing expert in 6 months! Step into roles like strategist, analyst, or manager and boost your career. Enroll now and grow fast')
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
			<li>Courses</li>
		</ul>
		<h1 class="breadcrumb-title">Master in Digital Marketing</h1>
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
								<p>Duration: 6
									Months</p>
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
					<div class="course-description ">
						<p>{!! $course->description !!}</p>

						<h3 style="margin-bottom: 10px;">Career Opportunities:</h3>
						<ul class="custom-dis">
							<li>

								Digital Marketing Executive / Manager
							</li>
							<li>

								SEO Specialist
							</li>
							<li>

								Social Media Marketer
							</li>
							<li>

								PPC &amp; Ads Expert
							</li>
							<li>

								Content Strategist
							</li>
							<li>

								Freelancer or Consultant
							</li>
						</ul>
					</div> <!-- /.course-description -->


					<!-- End of .course-panel -->
				</div>
				<!-- /.course-details-content -->

				<!-- ************************ Theme Sidebar *************************** -->
				<!-- <div class="col-lg-3 col-md-4 col-sm-6 col-xs-12 theme-sidebar"> -->
				<div class="sidebar-outer">
					<div id="sidebars" class="sidebars">
						<div class="course-module-section">
							<h2>Master – 6 Months Module of the Course</h2>

							<!-- Month 1 -->
							<h4>Month 1: Advanced Foundation</h4>
							<h4>Module 1: Digital Marketing Ecosystem</h4>
							<ul>
								<li>Marketing funnel & customer journey</li>
								<li>Buyer persona creation</li>
								<li>Marketing psychology</li>
							</ul>

							<h4>Module 2: Website Creation & Optimization</h4>
							<ul>
								<li>WordPress full setup</li>
								<li>Landing page creation</li>
								<li>Website speed & UX basics</li>
							</ul>

							<!-- Month 2 -->
							<h4>Month 2: Advanced SEO</h4>
							<h4>Module 3: Search Engine Optimization – Advanced</h4>
							<ul>
								<li>Advanced keyword research</li>
								<li>Technical SEO</li>
								<li>On-page + Schema</li>
								<li>High-authority backlinks</li>
								<li>Local SEO</li>
							</ul>

							<h4>Module 4: SEO Tools</h4>
							<ul>
								<li>Ahrefs / SEMrush overview</li>
								<li>Screaming Frog</li>
								<li>SEO reporting</li>
							</ul>

							<!-- Month 3 -->
							<h4>Month 3: Paid Advertising (Performance Marketing)</h4>
							<h4>Module 5: Google Ads – Advanced</h4>
							<ul>
								<li>Search, Display, Video, Shopping Ads</li>
								<li>Conversion tracking</li>
								<li>Remarketing</li>
								<li>Budget scaling strategies</li>
							</ul>

							<h4>Module 6: Meta Ads – Advanced</h4>
							<ul>
								<li>Funnel-based ads</li>
								<li>Custom & Lookalike audiences</li>
								<li>Lead generation & sales ads</li>
								<li>A/B testing</li>
							</ul>

							<!-- Month 4 -->
							<h4>Month 4: Social, Content & Video Marketing</h4>
							<h4>Module 7: Advanced Social Media Marketing</h4>
							<ul>
								<li>Instagram growth strategies</li>
								<li>LinkedIn personal branding</li>
								<li>Influencer marketing</li>
							</ul>

							<h4>Module 8: Content & Copywriting</h4>
							<ul>
								<li>Ad copy psychology</li>
								<li>Sales pages & landing page copy</li>
								<li>Email copywriting</li>
							</ul>

							<h4>Module 9: Video & YouTube Marketing</h4>
							<ul>
								<li>YouTube SEO</li>
								<li>Shorts & Reels strategy</li>
								<li>Video ads basics</li>
							</ul>

							<!-- Month 5 -->
							<h4>Month 5: Automation, Analytics & Growth</h4>
							<h4>Module 10: Email & WhatsApp Marketing</h4>
							<ul>
								<li>Email campaigns</li>
								<li>Automation tools</li>
								<li>WhatsApp & CRM integration</li>
							</ul>

							<h4>Module 11: Analytics & Tracking</h4>
							<ul>
								<li>Google Analytics 4</li>
								<li>Conversion & event tracking</li>
								<li>ROI & performance reports</li>
							</ul>

							<h4>Module 12: AI Tools for Digital Marketing</h4>
							<ul>
								<li>AI for content, ads & SEO</li>
								<li>Prompt basics</li>
								<li>Productivity automation</li>
							</ul>

							<!-- Month 6 -->
							<h4>Month 6: Freelancing, Agency & Career Building</h4>
							<h4>Module 13: Freelancing & Client Acquisition</h4>
							<ul>
								<li>Fiverr, Upwork, Freelancer setup</li>
								<li>Proposal writing</li>
								<li>Client handling</li>
							</ul>

							<h4>Module 14: Agency Model & Scaling</h4>
							<ul>
								<li>Pricing strategies</li>
								<li>Proposal & contract</li>
								<li>Team & outsourcing</li>
							</ul>

							<h4>Module 15: Live Projects & Internship</h4>
							<ul>
								<li>Real client campaigns</li>
								<li>Full digital marketing strategy</li>
								<li>Portfolio creation</li>
							</ul>

							<p class="course-footer">
								Our all-inclusive Master in Digital Marketing course prepares you thoroughly
								to compete in the digital world at the global level.
							</p>
						</div>
					</div>
				</div>

			</div> <!-- /.row -->
		</div> <!-- /.container -->
	</div> <!-- /.course-details -->
	@endsection