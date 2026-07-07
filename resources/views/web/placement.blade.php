@extends('layouts.web.master')
@section('meta_title', 'Launch your career with SkillsGrow placement support')
@section('meta_description', 'Start your career with SkillsGrow! Our placement cell offers 100% job assistance, connecting you with top companies and placing you in the right role. Apply now')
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
			<li>Placement</li>
		</ul>
		<h1 class="breadcrumb-title">Placement </h1>
	</div> <!-- /.opacity -->
</div> <!-- /.theme-inner-banner -->



<!-- 
			=============================================
				Blog Grid
			============================================== 
			-->
<div class="blog-grid section-margin-top">
	<div class="container">
		<div class="row">
			<h2>Dedicated Placement Support for Career Success</h2>
			<p style="width:100%; margin:auto; margin-bottom:20px; text-align: justify;">Our Placement Cell is committed to ensuring that every student is industry-ready and confidently placed in a role that matches their skills and career aspirations. With a strong network of hiring partners across Digital Marketing agencies, IT companies, startups, and corporate organizations, we provide students with consistent access to real job opportunities.
				We offer a <strong>100% job assistance</strong> through structured career support that includes resume building, portfolio development, interview preparation, mock interviews, and soft-skills training. Our placement team works closely with students from the beginning of the course until successful placement is achieved.
				<br><br>
				Students benefit from direct interview opportunities, placement drives, and referrals through our corporate partners. We focus on practical exposure through live projects and real-world assignments, ensuring students are well-prepared to meet industry expectations.
				Our goal goes beyond placement we aim to build long-term careers. With continuous guidance, post-placement support, and industry mentoring, we help students secure stable, growth-oriented roles in the Digital Marketing and IT sectors.
			</p>
		</div> <!-- /.row -->
	</div> <!-- /.container -->
</div> <!-- /.blog-grid -->

<div class="companies">

	<div class="container">
		<div class="row">
			<!-- <h2>Our Partners</h2> -->

			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/1.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>

			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/2.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/3.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/4.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/5.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/6.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/7.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/8.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/9.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/10.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/11.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
			<div class="col-lg-3 col-md-4 col-sm-6 col-xs-6 col-6">
				<div class="image-box">
					<img src="{{ asset('assets/images/gallery/12.webp') }}" loading="lazy" alt="placement_partner_logos">
				</div>
			</div>
		</div>
	</div>





</div>
</div> <!-- /.container -->
@endsection