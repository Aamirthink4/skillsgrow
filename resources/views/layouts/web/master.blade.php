<!DOCTYPE html>
<html lang="en">

<head>
	<meta charset="UTF-8">
	<meta name="csrf-token" content="{{ csrf_token() }}">
	<!-- For IE -->
	<meta http-equiv="X-UA-Compatible" content="IE=edge">

	<!-- For Resposive Device -->
	<meta name="viewport" content="width=device-width, initial-scale=1.0">

	<title>@yield('meta_title')</title>

	<meta name="description" content="@yield('meta_description')">

	{{-- Schema --}}
	@yield('schema')

	<!-- Favicon -->
	<link rel="icon" type="image/png" sizes="56x56" href="{{ asset('assets/images/fav-icon/icon.ico ') }}">


	<!-- Main style sheet -->
	<link href="{{ asset('assets/css/style.css') }}" rel="stylesheet">


	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">


	<!-- responsive style sheet -->
	<link rel="stylesheet" type="text/css" href="{{ asset('assets/css/responsive.css') }}">

	<!-- search console -->
	<meta name="google-site-verification" content="r_vRxUEy13aBlLRQFdwSQmkwp2VvNUlw-bgQECXHhBk" />

	<!-- canonical tag -->
	<link rel="canonical" href="{{ url()->current() }}">

	<!-- <link rel="stylesheet" type="text/css" href="{{ asset('assets/css/registration-form.css') }}"> -->


	<!-- Google tag (gtag.js) old -->
	<!-- <script async src="https://www.googletagmanager.com/gtag/js?id=AW-17832834770">
	</script>
	<script>
		window.dataLayer = window.dataLayer || [];

		function gtag() {
			dataLayer.push(arguments);
		}
		gtag('js', new Date());

		gtag('config', 'AW-17832834770');
	</script> -->
	<!-- old gtag -->


	<script async src="https://www.googletagmanager.com/gtag/js?id=G-E3799WHM17"></script>
	<script>
		window.dataLayer = window.dataLayer || [];

		function gtag() {
			dataLayer.push(arguments);
		}
		gtag('js', new Date());

		gtag('config', 'G-E3799WHM17');
	</script>

</head>

<body>
	<div class="main-page-wrapper">

		<!-- ===================================================
				Loading Transition
			==================================================== -->
		<div id="loader-wrapper">
			<div id="loader"></div>
		</div>

		<!-- 
			=============================================
				Theme Header
			============================================== 
			-->
		<header class="header-wrapper">
			<div class="top-header bg-one">
				<div class="container">
					<div class="row align">
						<div class="col-sm-6 col-xs-12 left-list">
							<ul>
								<!-- <li><a href="#">Register</a></li>
								<li><a href="#">Login</a></li> -->
								<!-- <li><a href="mailto:{{ $header_setting->email }}"><i class="fa fa-envelope" aria-hidden="true"></i>
											{{ $header_setting->email }}</a></li> -->
								<li><a href="tel:+91{{ $header_setting->phone }}"><i class="fa fa-phone" aria-hidden="true"></i> +91 {{ $header_setting->phone }}</a></li>
								<li>
									<a href="https://wa.me/91{{ $header_setting->whatsapp }}" target="_blank">
										<i class="fab fa-whatsapp" aria-hidden="true"></i> +91 {{ $header_setting->whatsapp }}
									</a>
								</li>

							</ul>
						</div> <!-- /.left-list -->

						<div class="col-sm-6 col-xs-12 right-list text-right">
							<ul>
								<div class="join-us-wrapper">
									<p class=" btn-open">
										<a href="javascript:void(0)" class="enroll-course-btn">Enroll Course </a>
									</p>
									<p class="join-us">
										<a href="javascript:void(0)" class="job-opportunity-btn" id="jobBtn">
											Job Seeker
										</a>
									</p>
									<p class="join-us">
										<a href="javascript:void(0)" class=" hire-staff-btn">
											Hire Staff
										</a>
									</p>
								</div>
							</ul>
						</div>
					</div> <!-- /.row -->
				</div> <!-- /.container -->
			</div> <!-- /.top-header -->

			<div class="theme-menu-wrapper">
				<div class="container">
					<div class="main-content-wrapper ">
						<!-- Logo -->
						<div class="logo "><a href="{{ route('home') }}"><img src="{{ asset('assets/images/logo/skillsgrow-header.svg') }}"
									alt="Logo"></a></div>
						<!-- ============================ Theme Menu ========================= -->
						<nav class="theme-main-menu navbar " id="mega-menu-wrapper">
							<!-- Brand and toggle get grouped for better mobile display -->
							<div class="navbar-header">
								<button type="button" class="navbar-toggle collapsed" data-toggle="collapse"
									data-target="#navbar-collapse-1" aria-expanded="false">
									<span class="sr-only">Toggle navigation</span>
									<span class="icon-bar"></span>
									<span class="icon-bar"></span>
									<span class="icon-bar"></span>
								</button>
							</div>
							<!-- Collect the nav links, forms, and other content for toggling -->
							<div class="collapse navbar-collapse" id="navbar-collapse-1">
								<ul class="nav">
									<li><a href="{{ route('home') }}">Home</a>
									</li>
									<!-- <li class="dropdown-holder"><a href="#">Event</a>
										<ul class="sub-menu">
											<li><a href="events.html">Event</a></li>
											<li><a href="event-details.html">Event Details</a></li>
										</ul>
									</li> -->
									<li class="dropdown-holder cus-dropholder"><a href="{{ route('web.about') }}">About Us</a>
										<ul class="sub-menu">
											<!-- <li><a href="about-us.html">About us</a></li>
											<li><a href="gallery.html">Gallery</a></li>
											<li><a href="faq.html">Faq</a></li> -->
											<!-- <li class="dropdown-holder"><a href="shop.html">Shop</a>
												<ul class="second-sub-menu">
													<li><a href="shop-single.html">Shop Details</a></li>
												</ul>
											</li> -->
										</ul>
									</li>
									<li class="dropdown-holder "><a href="#">Courses <i class="fa fa-angle-down"
												aria-hidden="true"></i></a>
										<ul class="sub-menu">
											<li class="dropdown-holder"><a href="">Digital Marketing</a>
												<ul class="second-sub-menu">
													<li><a href="{{ route('web.advanced') }}">Basic in Digital Marketing [3 months]</a>
													</li>
													<li><a href="{{ route('web.master') }}">Master in Digital Marketing [6 months]</a>
													</li>
													<li><a href="{{ route('web.weekend') }}">Weekend Classes for Digital Marketing [6 months]</a>
													</li>
												</ul>
											</li>
											<li class="dropdown-holder"><a href="">Information Technology (IT)</a>
												<ul class="second-sub-menu">
													<li><a href="{{ route('web.designing') }}">Web Designing [6 months]</a>
													</li>
													<li><a href="{{ route('web.php') }}">PHP Development [6 months]</a>
													</li>
													<li><a href="{{ route('web.java') }}">JAVA Full Stack [6 months]</a>
													</li>
												</ul>
											</li>
										</ul>
									</li>
									<li><a href="{{ route('web.faculty') }}">Faculty</a></li>
									<li><a href="{{ route('web.placement') }}">Placement</a></li>
									<li class="dropdown-holder cus-dropholder"><a href="{{ route('web.blog') }}">Blogs</a>
										<!-- <ul class="sub-menu">
											<li><a href="blog-grid.html">Blog Grid</a></li>
											<li><a href="blog-list.html">Blog with sidebar</a></li>
											<li><a href="blog-details.html">Blog details</a></li>
										</ul> -->
									</li>
									<li><a href="{{ route('web.contact') }}">Contact</a></li>
									<!-- <li class="join-us"><a href="{{ route('web.enroll.now') }}" class="theme-solid-button">Apply Now</a></li> -->
								</ul>
							</div><!-- /.navbar-collapse -->
						</nav> <!-- /.theme-main-menu -->
					</div> <!-- /.main-content-wrapper -->
				</div> <!-- /.container -->
			</div> <!-- /.header-wrapper -->
		</header> <!-- /.theme-menu-wrapper -->


		@yield('content')


		<!-- 
			=============================================
				Footer
			============================================== 
			-->



		<footer class="theme-footer mt-10">
			<div class="container">
				<div class="top-footer row">
					<div class="col-sm-6 col-xs-12 footer-logo-widget">
						<div class="wrapper">
							<div class="logo"><a href="{{ route('home') }}"><img src="{{ asset('assets/images/logo/skillsgrow.svg') }}"
										alt=""></a>
							</div>
							<p>SkillsGrow Training Institute is your go-to Digital Marketing Training Institute in
								Noida. Training individuals and businesses with the fundamentals of Digital Marketing.
							</p>
							<ul class="social-icon">
								@if($header_setting->show_facebook == 1)
								<li><a href="{{ $header_setting->facebook_url }}" target="_blank" class="tran3s"><i class="fa-brands fa-facebook"></i></a>
								</li>
								@endif
								@if($header_setting->show_instagram == 1)
								<li><a href="{{ $header_setting->instagram_url }}" target="_blank" class="tran3s"><i class="fa-brands fa-instagram"></i></a>
								</li>
								@endif
								@if($header_setting->show_youtube == 1)
								<li><a href="{{ $header_setting->youtube_url }}" target="_blank" class="tran3s"><i class="fa-brands fa-youtube"></i></a>
								</li>
								@endif
								@if($header_setting->show_twitter == 1)
								<li><a href="{{ $header_setting->twitter_url }}" target="_blank" class="tran3s"><i class="fa-brands fa-x-twitter"></i></a>
								</li>
								@endif
								@if($header_setting->show_linkedin == 1)
								<li><a href="{{ $header_setting->linkedin_url }}" target="_blank" class="tran3s"><i class="fa-brands fa-linkedin"></i></a></li>
								@endif
							</ul>

						</div>



					</div> <!-- /.footer-logo-widget -->
					<div class="col-sm-3 col-xs-12 footer-list">
						<h4>Courses</h4>
						<div class="row">
							<div class="col-md-6 col-sm-12 col-xs-6">
								<ul>
									<li><a href="{{ route('web.advanced') }}">Basic Course</a></li>
									<li><a href="{{ route('web.master') }}">Master Course</a></li>
									<li><a href="{{ route('web.weekend') }}">Weekend Course</a></li>
									<li><a href="{{ route('web.designing') }}">Web Designing Course</a></li>
									<li><a href="{{ route('web.php') }}">PHP Course</a></li>
									<li><a href="{{ route('web.java') }}">JAVA Course</a></li>
								</ul>
							</div>
						</div>
					</div> <!-- /.footer-list -->
					<div class="col-sm-3 col-xs-12 footer-list">
						<h4>Quick links</h4>
						<div class="row">
							<div class="col-md-12 col-sm-12 col-xs-12">
								<ul>
									<li><a href="{{ route('home') }}">Home</a></li>
									<li><a href="{{ route('web.about') }}">About us</a></li>
									<li><a href="{{ route('web.blog') }}">Blogs</a></li>
									<!-- <li><a href="#">Students Achievements</a></li> -->
									<li><a href="{{ route('web.contact') }}">Contact us</a></li>
									<!-- <li><a href="{{ route('web.online.payment') }}">Online Payment</a></li> -->
									<li>
										<a href="{{ route('web.online.payment') }}" class="online-payment-btn"> Online Payment </a>
									</li>
								</ul>
							</div>
						</div>
					</div>
					<!-- /.footer-list -->


					<!-- <h6>Working Hours</h6>
							<ul>
								<li><i class="flaticon-stopwatch"></i> Monday -Sturday at 09:30am-6:30pm</li>
								<li><i class="flaticon-map-line"></i> 2nd floor, Nukleus - 29, Sector-142 Noida, UP
									201305 </li>
							</ul> -->

				</div> <!-- /.top-footer -->
				<div class="time">
					<p>
						<span class="address-text">
							<i class="flaticon-map-line"></i> {{ $header_setting->address }} &nbsp;
						</span>

						<a href="tel:+91{{ $header_setting->phone }}" class="phone-text">
							<i class="fa fa-phone"></i> +91 {{ $header_setting->phone }} &nbsp;
						</a>

						<a href="https://wa.me/91{{ $header_setting->whatsapp }}" target="_blank" class="whatsapp-text">
							<i class="fab fa-whatsapp"></i> +91 {{ $header_setting->whatsapp }}
						</a>
					</p>
				</div>

			</div> <!-- /.container -->

			<div class="bottom-footer">
				<div class="container">
					<div class="inner-box">
						<p>Copyright © 2025-26 | <a href="https://skillsgrow.co.in" class="tran3s">Skillsgrow</a>
							Developed
							by <a href="https://thinkadvertizing.com" class="tran3s" target="_blank">Think Advertizing
								Media</a></p>
						<p><a href="{{ route('web.privacy') }}">Privacy Policy</a> &nbsp; | &nbsp; <a href="{{ route('web.terms') }}">Terms & Conditioins</a> &nbsp; | &nbsp; <a href="{{ route('web.refund') }}">Refund Policy</a></p>
					</div>
				</div> <!-- /.container -->
			</div> <!-- /.bottom-footer -->
		</footer>


		<!-- Scroll Top Button -->
		<button class="scroll-top tran3s">
			<i class="fa fa-angle-up" aria-hidden="true"></i>
		</button>


		<!-- popup code -->

		<div class="modal-wrapper">
			<div class="modals">
				<div class="btn-close">X</div>
				<div class="clear"></div>
				<div class="content modal-wrap">
					<div class="digital-m ">
						<a href="{{ route('web.enroll.now') }}" style="color:#ffffff;" class="modal-boxes">digital Marketing</a>
					</div>
					<div class="inform-t ">
						<a href="{{ route('web.enroll.it') }}" style="color:#ffffff;" class="modal-boxes">information & technology</a>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Js File_________________________________ -->

	<!-- j Query -->
	<script src="{{ asset('assets/vendor/jquery.2.2.3.min.js') }}"></script>
	<!-- Bootstrap JS -->
	<script src="{{ asset('assets/vendor/bootstrap/bootstrap.min.js') }}"></script>
	<!-- Bootstrap Select JS -->
	<script type="text/javascript" src="{{ asset('assets/vendor/bootstrap-select/dist/js/bootstrap-select.min.js') }}"></script>
	<!-- Camera Slider -->
	<script type='text/javascript' src="{{ asset('assets/vendor/Camera-master/scripts/jquery.mobile.customized.min.js') }}"></script>
	<script type='text/javascript' src="{{ asset('assets/vendor/Camera-master/scripts/jquery.easing.1.3.js') }}"></script>
	<script type='text/javascript' src="{{ asset('assets/vendor/Camera-master/scripts/camera.min.js') }}"></script>
	<!-- Mega menu  -->
	<script type="text/javascript" src="{{ asset('assets/vendor/bootstrap-mega-menu/js/menu.js') }}"></script>
	<!-- WOW js -->
	<script src="{{ asset('assets/vendor/WOW-master/dist/wow.min.js') }}"></script>
	<!-- owl.carousel -->
	<script src="{{ asset('assets/vendor/owl-carousel/owl.carousel.min.js') }}"></script>
	<!-- Fancybox -->
	<script type="text/javascript" src="{{ asset('assets/vendor/fancybox/dist/jquery.fancybox.min.js') }}"></script>

	<!-- js count to -->
	<script type="text/javascript" src="{{ asset('assets/vendor/jquery.appear.js') }}"></script>
	<script type="text/javascript" src="{{ asset('assets/vendor/jquery.countTo.js') }}"></script>
	<!-- Circle Progress -->
	<script type="text/javascript" src="{{ asset('assets/vendor/circle-progress.js') }}"></script>

	<!-- Theme js -->
	<script type="text/javascript" src="{{ asset('assets/js/theme.js') }}"></script>
	<script type="text/javascript" src="{{ asset('assets/js/counter.js') }}"></script>

	@include('web.job-opportunity-modal')
	@include('web.hire-staff-modal')
	<!-- Fixed Bottom CTA -->

	<!-- Top CTA Bar -->
	<div class="top-cta-bar">
		<div class="cta-container">
			@if($brochure && $brochure->file)
			<!-- <a href="{{ asset('storage/'.$brochure->file) }}"
				target="_blank"
				class="cta-btn-1 brochure-btn">
				{{ $brochure->title }}
			</a> -->
			<a href="javascript:void(0)"
				class="cta-btn-1 brochure-btn"
				id="brochureBtn">
				{{ $brochure->title }}
			</a>
			@endif
			<a href="{{ route('webinar.form') }}" class="cta-btn-1 webinar-btn">Webinar</a>
		</div>
	</div>
	<!-- Brochure Modal -->
	<div id="brochureModal" class="brochure-modal">
		<div class="brochure-content">
			<span class="close-brochure">&times;</span>

			<h3>Brochure Download</h3>

			<form id="brochureForm" method="post" action="{{ route('brochure.enquiry') }}">
				@csrf

				<input type="text" name="name" placeholder="Your Name">
				<span class="error name_error"></span>

				<input type="email" name="email" placeholder="Your Email">
				<span class="error email_error"></span>

				<input type="text" name="phone" placeholder="Your Phone">
				<span class="error phone_error"></span>

				<textarea name="address" placeholder="Your Address"></textarea>
				<span class="error address_error"></span>

				<button type="submit" class="download-btn">
					Submit
				</button>
			</form>
		</div>
	</div>

	<!-- Enquiry Popup -->
	@if (Request::is('/'))
	<div id="enquiryModal" class="enquiry-modal">

		<div class="enquiry-box">

			<span class="close-enquiry">&times;</span>

			<h3 class="enquiry-title">Quick Enquiry</h3>
			<div class="success-message alert alert-success" style="display:none;"></div>
			<form id="enquiryForm" action="{{ route('enquiry.submit') }}" method="POST">

				@csrf

				<div class="form-group">
					<input type="text" name="name" placeholder="Your Name">
					<span class="error name_error"></span>
				</div>

				<div class="form-group">
					<input type="email" name="email" placeholder="Your Email">
					<span class="error email_error"></span>
				</div>

				<div class="form-group">
					<input type="text" name="phone" placeholder="Phone Number" maxlength="10">
					<span class="error phone_error"></span>
				</div>

				<div class="form-group">
					<select name="course">
						<option value="">Select Course</option>
						<option value="Digital Marketing">Digital Marketing</option>
						<option value="Information Technology (IT)">Information Technology</option>
					</select>
					<span class="error course_error"></span>
				</div>

				<div class="form-group">
					<textarea name="message" placeholder="Your Message"></textarea>
					<span class="error message_error"></span>
				</div>
				<div class="mb-3" style="display:flex ; align-items : start ; gap: 8px">
					<input type="checkbox" name="consent" class="form-check-input mr-2" style="margin-top: 0px;" id="consentCheckbox" required>
					<label class="form-check-label" for="consentCheckbox" style="line-height:1.4;">
						I hereby authorize to send notifications on SMS/ Messages/ Promotional/ informational messages.
					</label>
				</div>

				<button type="submit" class="submit-btn">Submit Enquiry</button>

			</form>

		</div>

	</div>
	@endif

	<!-- end popup enquiry -->



	<script>
		$(document).ready(function() {

			/*** =========================
			 * Enquiry Popup Logic
			 * ========================= **/
			// Show popup after 1 second
			setTimeout(function() {
				$('#enquiryModal').css("display", "flex").hide().fadeIn();
			}, 1000);

			// Close enquiry popup
			$('.close-enquiry').click(function() {
				$('#enquiryModal').fadeOut();
			});

			// Enquiry form submit
			$('#enquiryForm').submit(function(e) {
				e.preventDefault();

				// Clear only enquiry modal errors
				$('#enquiryForm .error').html('');

				// Get form values
				let name = $('input[name="name"]', this).val().trim();
				let email = $('input[name="email"]', this).val().trim();
				let phone = $('input[name="phone"]', this).val().trim();
				let course = $('select[name="course"]', this).val();
				let message = $('textarea[name="message"]', this).val().trim();

				let valid = true;

				// Validation
				if (name === '') {
					$('.name_error', this).html("Name is required");
					valid = false;
				}
				if (email === '') {
					$('.email_error', this).html("Email is required");
					valid = false;
				} else {
					let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
					if (!emailPattern.test(email)) {
						$('.email_error', this).html("Enter valid email");
						valid = false;
					}
				}
				if (phone === '') {
					$('.phone_error', this).html("Phone number required");
					valid = false;
				} else if (!/^[0-9]{10}$/.test(phone)) {
					$('.phone_error', this).html("Enter valid 10 digit phone");
					valid = false;
				}
				if (course === '') {
					$('.course_error', this).html("Please select course");
					valid = false;
				}
				if (message === '') {
					$('.message_error', this).html("Message required");
					valid = false;
				}
				// ✅ Consent checkbox
				if (!$('#consentCheckbox').is(':checked')) {
					$('.consent_error').html("You must agree to receive notifications.");
					valid = false;
				} else {
					$('.consent_error').html('');
				}

				// Submit via AJAX if valid
				if (valid) {
					$.ajax({
						url: $(this).attr('action'),
						type: "POST",
						data: $(this).serialize(),
						success: function(response) {

							if (response.status) {

								$('.success-message')
									.html("Enquiry submitted successfully! Our team will contact you soon.")
									.fadeIn();

								$('#enquiryForm')[0].reset();

								// Hide popup after 3 seconds
								setTimeout(function() {
									$('#enquiryModal').fadeOut();
								}, 3000);

							}
						},
						error: function(xhr) {
							if (xhr.status === 422) {
								let errors = xhr.responseJSON.errors;
								$.each(errors, function(key, value) {
									$('#enquiryForm .' + key + '_error').html(value[0]);
								});
							}
						}
					});
				}

			});

			/*** =========================
			 * Brochure Modal Logic
			 * ========================= **/
			$('#brochureBtn').click(function() {
				$('#brochureModal').fadeIn();
			});

			$('.close-brochure').click(function() {
				$('#brochureModal').fadeOut();
			});

			$('#brochureForm').submit(function(e) {
				e.preventDefault();

				// Clear only brochure modal errors
				$('#brochureForm .error').html('');

				$.ajax({
					url: $(this).attr('action'),
					type: "POST",
					data: $(this).serialize(),
					success: function(response) {
						if (response.status) {
							$('#brochureModal').fadeOut();
							$('#brochureForm')[0].reset();
							// Redirect/download file
							window.location.href = "{{ asset('storage/'.$brochure->file) }}";
						}
					},
					error: function(xhr) {
						if (xhr.status === 422) {
							let errors = xhr.responseJSON.errors;
							$.each(errors, function(key, value) {
								$('#brochureForm .' + key + '_error').html(value[0]);
							});
						}
					}
				});
			});

		});
	</script>

	<style>
		/* Enquiry Modal */
		.enquiry-modal {
			position: fixed;
			top: 0;
			left: 0;
			width: 100%;
			height: 100%;
			background: rgba(0, 0, 0, 0.6);
			display: none;
			align-items: center;
			justify-content: center;
			z-index: 9999;
		}

		/* Modal Box */
		.enquiry-box {
			background: #fff;
			width: 460px;
			padding: 35px;
			border-radius: 8px;
			position: relative;
			box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
		}

		/* Close Button */
		.close-enquiry {
			position: absolute;
			top: 12px;
			right: 18px;
			font-size: 22px;
			cursor: pointer;
			color: #333;
		}

		/* Title */
		.enquiry-title {
			text-align: center;
			margin-bottom: 20px;
			font-weight: 600;
		}

		/* Inputs */
		.form-group {
			margin-bottom: 15px;
		}

		.form-group input,
		.form-group select,
		.form-group textarea {
			width: 100%;
			padding: 10px 12px;
			border: 1px solid #ddd;
			border-radius: 4px;
			font-size: 14px;
		}

		.form-group textarea {
			height: 80px;
		}

		/* Button */
		.submit-btn {
			width: 100%;
			background: #d02121f5;
			border: none;
			padding: 12px;
			color: #fff;
			font-weight: 600;
			border-radius: 4px;
			cursor: pointer;
			margin-left: 130px !important;
		}

		/* Error */
		.error {
			color: red;
			font-size: 12px;
		}

		.enquiry-modal .form-check-input {
			width: 18px;
			height: 18px;
		}

		.enquiry-modal .form-check-label {
			font-size: 14px;
			line-height: 1.4;
		}

		@media (max-width: 768px) {
			.submit-btn {
				margin-left: 93px !important;
				margin-top: 10px !important;
			}
		}

		@media (max-width: 767px) {

			.right-list {
				text-align: center !important;
				padding: 5px 0;
			}

			.right-list ul {
				padding: 0;
				margin: 0;
			}

			.join-us-wrapper {
				display: flex !important;
				flex-direction: row !important;
				justify-content: center !important;
				align-items: center !important;
				flex-wrap: nowrap !important;
				gap: 5px !important;
			}

			.join-us-wrapper p {
				margin: 0 !important;
			}

			.join-us-wrapper .btn-open,
			.join-us-wrapper .join-us {
				margin: 0 !important;
				flex: 1;
				text-align: center;
			}

			.join-us-wrapper a {
				display: block;
				padding: 6px 8px !important;
				font-size: 11px !important;
				white-space: nowrap;
			}
		}
	</style>

	<script>
		$(document).ready(function() {

			$('#brochureBtn').click(function() {
				$('#brochureModal').fadeIn();
			});

			$('.close-brochure').click(function() {
				$('#brochureModal').fadeOut();
			});

			$('#brochureForm').submit(function(e) {

				e.preventDefault();

				$('.error').html('');

				$.ajax({

					url: $(this).attr('action'),
					type: "POST",
					data: $(this).serialize(),

					success: function(response) {

						if (response.status) {

							$('#brochureModal').fadeOut();
							$('#brochureForm')[0].reset();

							window.location.href = "{{ asset('storage/'.$brochure->file) }}";

						}

					},

					error: function(xhr) {

						if (xhr.status === 422) {

							let errors = xhr.responseJSON.errors;

							$.each(errors, function(key, value) {

								$('.' + key + '_error').html(value[0]);

							});

						}

					}

				});

			});

		});
	</script>

	<!-- Floating WhatsApp Button -->
	<a href="https://wa.me/919711555226"
		class="whatsapp-float-btn"
		target="_blank">

		<i class="fab fa-whatsapp"></i>

	</a>
</body>

</html>