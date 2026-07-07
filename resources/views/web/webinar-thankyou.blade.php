@extends('layouts.web.master')
@section('content')

<div class="container">
    <div id="wrapper" class="text-center py-4 py-md-5 px-3">

        <h1 class="fw-bold mb-3">You're Registered 🎉</h1>

        <p class="mb-4">
            Thank you for registering for our webinar.
            We've sent the webinar details and joining link to your email.
        </p>

        <div class="d-flex flex-column flex-sm-row justify-content-center gap-3">
            <a href="{{ route('home') }}" class="btn btn-primary">
                Back Home
            </a>

            <a href="{{ route('web.contact') }}" class="btn btn-outline-dark">
                Contact Support
            </a>
        </div>

    </div>
</div>

@endsection