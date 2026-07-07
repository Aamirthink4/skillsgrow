@extends('layouts.web.master')
@section('content')

<div class="theme-inner-banner">
	<div class="opacity">
		<ul>
			<li><a href="{{ route('home') }}">Home</a></li>
			<li>/</a></li>
			<li>Success</li>
		</ul>
		<h1 class="breadcrumb-title">Success</h1>
	</div>
</div> 
<div class="container text-center" style="padding:50px 0;">
    <h2 style="color:green;">Payment Successful!</h2>

    <p>
        Thank you for enrolling.  
        Your payment has been received successfully.
    </p>

    <p>
        Our team will contact you shortly.
    </p>

    <a href="{{ route('home') }}" class="btn btn-success mt-3">
        Go to Home
    </a>
</div>
@endsection
