@extends('layouts.web.master')
@section('meta_title', 'A Top Institute: Providing Short-Term IT Courses')
@section('meta_description', 'Learn IT from industry professionals at a top Noida-based institute! Short-term courses help you gain practical skills and boost your career. contact today')
@section('schema')
@verbatim
<script type="application/ld+json">
	{
		"@context": "https://schema.org",
		"@type": "EducationalOrganization",
		"name": "SkillsGrow Training Institute",
		"url": "https://skillsgrow.co.in/",
		"logo": "https://skillsgrow.co.in/assets/images/logo/skillsgrow-header.svg",
		"description": "SkillsGrow is a professional training institute in Noida offering digital marketing and IT courses with 100% placement support.",
		"address": {
			"@type": "PostalAddress",
			"streetAddress": "2nd Floor, Nukleus - 29, Sector-142",
			"addressLocality": "Noida",
			"addressRegion": "UP",
			"postalCode": "201305",
			"addressCountry": "IN"
		},
		"telephone": "+919711555224",
		"email": "info@skillsgrow.co.in",
		"sameAs": [
			"https://www.facebook.com/profile.php?id=61578467524641",
			"https://www.instagram.com/skillsgrowofficial/",
			"https://www.youtube.com/@skillsgrow_official",
			"https://www.linkedin.com/company/skillsgrowofficial/?viewAsMember=true"
		],
		"founder": {
			"@type": "Person",
			"name": "Rizwan Alam"
		},
		"foundingDate": "2024",
		"contactPoint": {
			"@type": "ContactPoint",
			"contactType": "customer support",
			"telephone": "+919711555224",
			"email": "info@skillsgrow.co.in",
			"areaServed": "IN"
		},
		"hasOfferCatalog": {
			"@type": "OfferCatalog",
			"name": "Courses Offered",
			"itemListElement": [{
					"@type": "Offer",
					"itemOffered": {
						"@type": "Course",
						"name": "Advanced in Digital Marketing (3 Months)",
						"url": "https://skillsgrow.co.in/advanced-in-digital-marketing"
					}
				},
				{
					"@type": "Offer",
					"itemOffered": {
						"@type": "Course",
						"name": "Master in Digital Marketing (6 Months)",
						"url": "https://skillsgrow.co.in/master-in-digital-marketing"
					}
				},
				{
					"@type": "Offer",
					"itemOffered": {
						"@type": "Course",
						"name": "Web Designing (6 Months)",
						"url": "https://skillsgrow.co.in/web-designing"
					}
				}
			]
		}
	}
</script>
@endverbatim
@endsection
@section('content')

<!-- 
			=============================================
				Theme Main Banner
			============================================== 
			-->
<!-- Hero Section with Slider Start -->
<div class="hero-slider banner-one section-margin-bottom cus">
	<div class="slides carousel owl-carousel" id="slides">
		<!-- Slide 1 -->
		@foreach($banners as $banner)
		<div class="slide slide-one comman-slide" style="background-image: url('{{ asset('storage/' . $banner->image) }}');">
			<div class="container">
				<div class="hero-content">
					<h4 class="hero-title">{{ $banner->sub_title }}</h4>
					<h2 class="hero-title">{{ $banner->title }}</h2>
					<p class="hero-description">
						{!! $banner->description !!}
					</p>
					<a href="https://www.youtube.com/watch?v=cxmf-NCHK78" class="video-btn ">
						<span class="play-icon"></span> Watch Video
					</a>
				</div>
			</div>
		</div>
		@endforeach
	</div>
	<!-- Fixed Toggle Button -->
	<!-- <div class="lead-btn" id="toggleLeadForm">
		Get Quote
	</div> -->

	<!-- Lead Form (NO full overlay) -->
	<!-- <div class="lead-form-wrapper" id="leadForm">
		<div class="lead-form">
			<h4>Apply Now!</h4>
			<p>Submit your details, our team will contact you shortly.</p>

			<form>
				<input type="text" placeholder="Name*" required>

				<input type="tel" placeholder="Mobile No.*" pattern="[0-9]{10}" required>

				<input type="email" placeholder="Email ID*" required>

				<select required>
					<option value="">Select State*</option>
					<option>Andhra Pradesh</option>
					<option>Arunachal Pradesh</option>
					<option>Assam</option>
					<option>Bihar</option>
					<option>Chhattisgarh</option>
					<option>Goa</option>
					<option>Gujarat</option>
					<option>Haryana</option>
					<option>Himachal Pradesh</option>
					<option>Jharkhand</option>
					<option>Karnataka</option>
					<option>Kerala</option>
					<option>Madhya Pradesh</option>
					<option>Maharashtra</option>
					<option>Manipur</option>
					<option>Meghalaya</option>
					<option>Mizoram</option>
					<option>Nagaland</option>
					<option>Odisha</option>
					<option>Punjab</option>
					<option>Rajasthan</option>
					<option>Sikkim</option>
					<option>Tamil Nadu</option>
					<option>Telangana</option>
					<option>Tripura</option>
					<option>Uttar Pradesh</option>
					<option>Uttarakhand</option>
					<option>West Bengal</option>
					<option>Andaman and Nicobar Islands</option>
					<option>Chandigarh</option>
					<option>Dadra and Nagar Haveli and Daman and Diu</option>
					<option>Delhi</option>
					<option>Jammu and Kashmir</option>
					<option>Ladakh</option>
					<option>Lakshadweep</option>
					<option>Puducherry</option>
				</select>
				<button type="submit">Submit</button>
			</form>
		</div>
	</div> -->
</div>
<!-- Hero Section with Slider Ends -->

<!-- Marquee Section -->
<div class="notice-bar">
    <div class="marquee">
        <div class="marquee-content">
            ⚙️ Digital Marketing – New Batch Start 5 March 2026 |
            💻 Java Full Stack – New Batch Start 5 March 2026 |
            🖥️ PHP Development – New Batch Start 5 March 2026 |
            🌐 Web Designing – New Batch Start 5 March 2026 |

			⚙️ Digital Marketing – New Batch Start 5 March 2026 |
            💻 Java Full Stack – New Batch Start 5 March 2026 |
            🖥️ PHP Development – New Batch Start 5 March 2026 |
            🌐 Web Designing – New Batch Start 5 March 2026 |

			⚙️ Digital Marketing – New Batch Start 5 March 2026 |
            💻 Java Full Stack – New Batch Start 5 March 2026 |
            🖥️ PHP Development – New Batch Start 5 March 2026 |
            🌐 Web Designing – New Batch Start 5 March 2026 |
        </div>
    </div>
</div>

<!-- 
			=============================================
				Our Feature
			============================================== 
			-->
<div class="our-feature section-margin-top cus-section-margin-top">
	<div class="container">
		<div class="row">
			<div class="col-md-6 col-xs-12 float-right">
				<h1>Easy Steps to Improve Your Skills</h1>
				<p>Discover simple, practical steps that help you build better skills every
					day. Our structured learning approach, expert guidance, and hands-on activities make it
					easier for you to grow, improve, and confidently achieve your career goals.</p>
				<p>Learn new skills and sharpen your existing ones with our empowering programs designed for
					easy and effective learning. Participate in workshops, meet industry pros, and keep pace
					with the latest digital marketing trends. Grow faster; achieve your career goals confidently
					with us.</p>
				<a href="{{ route('web.about') }}" class="wow fadeInUp animated theme-solid-button theme-button">Know More</a>
			</div>
			<div class="col-md-6 col-xs-12"><img src="{{ asset('assets/images/home/shape.png') }}" alt="steps-to-improve" loading="lazy"></div>
			<!-- <div class="col-md-6 col-xs-12"><img src="{{ asset('assets/images/home/shape1-old.png') }}" alt="" loading="lazy"></div> -->
		</div> <!-- /.row -->
	</div> <!-- /.container -->
</div> <!-- /.our-feature -->


<!-- 
			=============================================
				Our Feature Course
			============================================== 
			-->
<div class="our-feature-course-one section-margin-top">
	<div class="container">
		<div class="row">
			<div class="col-md-4 col-sm-6 col-xs-12">
				<div class="feature-block">
					<div class="wrapper">
						<div class="icon"><i class="flaticon-exam"></i></div>
						<h5><a href="#">Select Courses</a></h5>
						<p>Select one of the best Professional courses that fit your requirement.</p>
					</div>
				</div> <!-- /.feature-block -->
			</div> <!-- /.col- -->
			<div class="col-md-4 col-sm-6 col-xs-12">
				<div class="feature-block">
					<div class="wrapper">
						<div class="icon"><i class="flaticon-book4"></i></div>
						<h5><a href="#">Learn Your Skill</a></h5>
						<p>Learn all the tricks of professional courses & become an expert.
						</p>
					</div>
				</div> <!-- /.feature-block -->
			</div> <!-- /.col- -->
			<div class="col-md-4 hidden-sm col-xs-12">
				<div class="feature-block">
					<div class="wrapper">
						<div class="icon"><i class="flaticon-book3"></i></div>
						<h5><a href="#">Getting Certification</a></h5>
						<p>Clear all the modules, and get certified as a Professional.</p>
					</div>
				</div> <!-- /.feature-block -->
			</div> <!-- /.col- -->
		</div> <!-- /.row -->
	</div> <!-- /.container -->
</div> <!-- /.our-feature-course-one -->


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
</div>





<!--
			=============================================
				Our Courses
			==============================================
			-->
<div class="our-courses section-margin-top">
	<div class="container">
		<div class="theme-title-one theme-title">
			<h2>Make A Career in Digital Marketing With Us</h2>
			<div class="icon"><i class="flaticon-book2"></i></div>
			<p>Kickstart your career with our premier digital marketing institute. Master the skills of SEO,
				PPC, social media, and more through expert mentorship. Our recognized certification courses lets
				you develop real-world skills to help you grab high-value job opportunities. Enroll at our
				institute today. Embark on your journey to becoming a digital marketing expert.</p>
		</div> <!-- /.theme-title-one -->

		<div class="row">
			@foreach($digitalMarketing as $course)
			<div class="col-md-6 col-sm-6 col-xs-12">
				<div class="single-course-block cus-single-course-block">
					<div class="image img-fluid" alt=""><img src="{{ asset('storage/' . $course->image) }}" width="370" height="347" alt="digital-marketing-courses" class=" img-fluid" loading="lazy"></div>
					<div class="text-box">
						@if(Str::contains($course->title, 'Advanced'))
						<h5 style="margin-bottom: 40px;"><i class=""></i><a href="{{ route('web.advanced') }}">{{ $course->title }}</a></h5>
						@elseif(Str::contains($course->title, 'Master'))
						<h5 style="margin-bottom: 40px;"><i class=""></i><a href="{{ route('web.master') }}">{{ $course->title }}</a></h5>
						@else
						<h5 style="margin-bottom: 40px;"><i class=""></i><a href="{{ route('web.weekend') }}">{{ $course->title }}</a></h5>
						@endif
						<ul>
							<li><i class="flaticon-hat"></i></li>
							<li><a href="{{ route('web.enroll.now') }}" class="wow fadeInUp animated theme-line-button"
									data-wow-delay="0.1s">Apply Now</a></li>
							@if(Str::contains($course->title, 'Advanced'))
							<li>3M</li>
							@else
							<li>6M</li>
							@endif
						</ul>
					</div> <!-- /.text-box -->
				</div> <!-- /.single-course-block -->
			</div> <!-- /.col- -->
			@endforeach
		</div> <!-- /.row -->
	</div> <!-- /.container -->
</div>

<!-- our-digital-marketing-courses -->


<div class="our-courses section-margin-top">
	<div class="container">
		<div class="theme-title-one theme-title">
			<h2>Make A Career in Information Technology (IT) With Us</h2>
			<div class="icon"><i class="flaticon-book2"></i></div>
			<p>Kickstart your career with our premier information technology institute. Master the skills of Web Designing,
				PHP, JAVA, and more through expert mentorship. Our recognized certification courses lets
				you develop real-world skills to help you grab high-value job opportunities. Enroll at our
				institute today. Embark on your journey to becoming a information technology expert.</p>
		</div> <!-- /.theme-title-one -->

		<div class="row">
			@foreach($iT as $course)
			<div class="col-md-6 col-sm-6 col-xs-12">
				<div class="single-course-block cus-single-course-block">
					<div class="image img-fluid" alt=""><img src="{{ asset('storage/' . $course->image) }}" width="370" height="347" alt="it-courses" class=" img-fluid" loading="lazy"></div>
					<div class="text-box">
						@if(Str::contains($course->title, 'Web'))
						<h5 style="margin-bottom: 40px;"><i class=""></i><a href="{{ route('web.designing') }}">{{ $course->title }}</a></h5>
						@elseif(Str::contains($course->title, 'PHP'))
						<h5 style="margin-bottom: 40px;"><i class=""></i><a href="{{ route('web.php') }}">{{ $course->title }}</a></h5>
						@elseif(Str::contains($course->title, 'JAVA'))
						<h5 style="margin-bottom: 40px;"><i class=""></i><a href="{{ route('web.java') }}">{{ $course->title }}</a></h5>
						@else
						<h5 style="margin-bottom: 40px;"><i class=""></i><a href="#">{{ $course->title }}</a></h5>
						@endif
						<ul>
							<li><i class="flaticon-hat"></i></li>
							<li><a href="{{ route('web.enroll.it') }}" class="wow fadeInUp animated theme-line-button"
									data-wow-delay="0.1s">Apply Now</a></li>
							<li>6M</li>
						</ul>
					</div> <!-- /.text-box -->
				</div> <!-- /.single-course-block -->
			</div> <!-- /.col- -->
			@endforeach
		</div> <!-- /.row -->
	</div> <!-- /.container -->
</div>

<!-- our-information-technology-courses -->


<!-- 
			=============================================
				Short Banner
			============================================== 
			-->
<div class="short-banner">
	<div class="container">
		<div class="main-bg-wrapper">
			<div class="opacity clearfix">
				<h4 class="float-left">To Grow your Digital Marketing Skills, Start Early 4 Ways to Explore
					Digital Marketing <br>
					with Your Child</h4>
				<a href="#" class="join-us btn-open float-right theme-line-button theme-button">Apply Now</a>
			</div> <!-- /.opacity -->
		</div> <!-- /.main-bg-wrapper -->
	</div> <!-- /.container -->
</div> <!-- /.short-banner -->



<!-- 
			=============================================
				Our Gallery
			============================================== 
			-->

<div class="our-feature section-margin-top cus-section-margin-top">
	<div class="container">
		<div class="row">
			<div class="col-md-6 col-xs-12">
				<h1>Our Placement Partners</h1>
				<p>We boast of powerful partnerships with leading names in the industry to ensure that our students secure rewarding career opportunities in digital marketing. Our strong corporate network helps you gain access to top companies that open doors to a high level of professional success.

					What truly sets us apart is our <strong>100% job assistance</strong>. From the moment you enroll, our dedicated placement support team works closely with you through personalized career mentoring, resume building, interview preparation, and mock interviews. We actively connect you with hiring partners, startups, agencies, and established brands to ensure every eligible student is placed in a role aligned with their skills and career goals.

					With continuous industry exposure, real-time project experience, and assured placement assistance, we don’t just train you—we commit to your career success. Our goal is simple: to help you transition confidently into the digital marketing industry with a secure job and long-term growth opportunities.</p>
				<a href="{{ route('web.placement') }}" class="wow fadeInUp  theme-solid-button theme-button animated" style="visibility: visible; animation-name: fadeInUp;">Know More</a>
			</div>

			<div class="col-md-6 col-xs-12"><img src="https://skillsgrow.co.in/assets/images/home/skills-website.png" alt="placement-assistance" loading="lazy"></div><!-- <div class="col-md-6 col-xs-12"><img src="https://skillsgrow.co.in/assets/images/home/shape1-old.png" alt="" loading="lazy"></div> -->
		</div>
	</div>
</div>
<div class="logo-slider">
	<div class="logo-slide-track">
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/1.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/2.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/3.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/4.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/5.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/6.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/7.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/8.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/9.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/10.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/11.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/12.webp') }}" loading="lazy" alt="placement_partner_logos"></div>

		<!-- Duplicate slides for infinite loop -->
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/1.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/2.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/3.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/4.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/5.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/6.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/7.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/8.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/9.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/10.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/11.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
		<div class="logo-slide"><img src="{{ asset('assets/images/gallery/12.webp') }}" loading="lazy" alt="placement_partner_logos"></div>
	</div>
</div>
</div> <!-- /.our-gallery -->

@endsection