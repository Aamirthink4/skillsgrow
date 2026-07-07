@extends('layouts.web.master')
@section('meta_title', '6-month weekend digital marketing course to enhance skills')
@section('meta_description', 'Advance your career with a 6-month weekend digital marketing course by a top institute! Learn 30+ tools, work on real projects, and gain skills. Enroll today')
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
		<h1 class="breadcrumb-title">Weekend Classes for Digital Marketing</h1>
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
									<p>Course Fee: <span class="discounted-price">₹20,000</span></p>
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
						<div class="sidebar-widget sidebar-list">
							<h3>Scope of the Course:</h3>
							<ul style="list-style: disc; margin-top:20px">
								<li>
									<p>Our empowering Masters in Digital Marketing course paves way for exciting and
										challenging roles for you as a strategist, analyst, or a digital marketing
										manager. This course gives a tremendous boost to your career.</p>
								</li>
								<li>
									<p>The scope of this course spans across industries. Students can also join digital
										marketing agency or even open their own agency after adequate experience. You
										gain the advantage of having a dynamic career with higher growth prospects.</p>
								</li>
								<li>
									<p>Our modules are aligned with the industry trends. The masters course is a more
										project-based training program with a competitive learning curve designed to
										make you future-ready. Internet technologies are constantly evolving. Gaining
										mastery over online marketing gives you the confidence and the expertise to
										align your strategies with the fast-changing digital world.</p>
								</li>
							</ul>

						</div> <!-- /.sidebar-list -->
					</div>
				</div>

			</div> <!-- /.row -->
		</div> <!-- /.container -->
	</div> <!-- /.course-details -->
	@endsection