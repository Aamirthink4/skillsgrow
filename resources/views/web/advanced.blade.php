@extends('layouts.web.master')
@section('meta_title', 'Become a master of Basic in Digital Marketing in 3-month')
@section('meta_description', 'Become a master of Basic in digital marketing in 3 months! Learn modern tools and techniques to thrive in today’s fast-changing digital world. Enroll now')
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
			<li>Basic in Digital Marketing</li>
		</ul>
		<h1 class="breadcrumb-title">Basic in Digital Marketing</h1>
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
								<p>Duration: 3 Months</p>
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
					<div class="course-description">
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
						<h3>Basic in Digital Marketing – 3 Months</h3>

						<div style="margin-top:20px; font-size:14px; line-height:1.6;">

							<strong>Month 1: Digital Marketing Foundation</strong><br>

							<strong>Module 1: Introduction to Digital Marketing</strong>
							<ul>
								<li>Digital Marketing & scope</li>
								<li>Traditional vs Digital Marketing</li>
								<li>Career paths & freelancing overview</li>
							</ul>

							<strong>Module 2: Website & Domain Basics</strong>
							<ul>
								<li>Domain, Hosting, SSL</li>
								<li>Website types (Business, Blog, E-commerce)</li>
								<li>WordPress introduction</li>
							</ul>

							<strong>Module 3: Content & Branding Basics</strong>
							<ul>
								<li>Branding fundamentals</li>
								<li>Content types (text, image, video)</li>
								<li>Canva for creatives</li>
							</ul>


							<strong>Month 2: Organic Marketing (SEO + Social)</strong><br>

							<strong>Module 4: Search Engine Optimisation (SEO) – Basics</strong>
							<ul>
								<li>How Google works</li>
								<li>Keyword research (basic)</li>
								<li>On-page SEO</li>
								<li>Off-page SEO introduction</li>
							</ul>

							<strong>Module 5: Social Media Marketing (SMM)</strong>
							<ul>
								<li>Facebook, Instagram, LinkedIn overview</li>
								<li>Profile & page optimization</li>
								<li>Content calendar planning</li>
								<li>Organic growth techniques</li>
							</ul>

							<strong>Month 3: Paid Ads + Practical Exposure</strong><br>

							<strong>Module 6: Google Ads – Basics</strong>
							<ul>
								<li>Google Ads overview</li>
								<li>Search Ads structure</li>
								<li>Keyword match types</li>
								<li>Basic campaign setup</li>
							</ul>

							<strong>Module 7: Meta Ads – Basics</strong>
							<ul>
								<li>Facebook & Instagram Ads overview</li>
								<li>Audience targeting</li>
								<li>Ad creatives & copy basics</li>
							</ul>

							<strong>Module 8: Analytics & Tools</strong>
							<ul>
								<li>Google Analytics overview</li>
								<li>Google Search Console</li>
								<li>Basic reporting</li>
							</ul>

							<strong>Module 9: Practical Projects</strong>
							<ul>
								<li>SEO audit (basic)</li>
								<li>Social media page handling</li>
								<li>Live ad demo (trainer account)</li>
							</ul>

						</div>
					</div>
					<!-- <div id="sidebars" class="sidebars">
<aside>
<div class="box box2">
<article class="recent-post">
<h4 class="post-cat"> Recent Post</h4>
<div class="post-box">
<div class="img"> <img src="{{ asset('assets/images/project-management.png') }}" alt="" width="80" height="80" loading="lazy"></div>
<div class="text">
<p class="title">Post Title</p>
<p class="description"> Post Description</p>
</div>
</div>

</article>

<div class="widget Label" data-version="1" id="Label2">
<div class="title-wrap"><h2>Tags</h2></div>
<div class="widget-content list-label-widget-content">
<ul>
<li>
<a dir="ltr" href="https://nasimdigitalworld.blogspot.com/search/label/BUSINESS">BUSINESS</a>
<span dir="ltr">(3)</span>
</li>
<li>
<a dir="ltr" href="https://nasimdigitalworld.blogspot.com/search/label/FOOD">FOOD</a>
<span dir="ltr">(1)</span>
</li>
<li>
<a dir="ltr" href="https://nasimdigitalworld.blogspot.com/search/label/TECHNOLOGY">TECHNOLOGY</a>
<span dir="ltr">(3)</span>
</li>
</ul>
<div class="clear"></div>
</div>
</div>

</div>

</aside>
</div> -->
				</div>

			</div>

			<!-- ************************ Theme Sidebar *************************** -->

		</div>
		<!-- /.row -->
	</div> <!-- /.container -->
</div> <!-- /.course-details -->
@endsection