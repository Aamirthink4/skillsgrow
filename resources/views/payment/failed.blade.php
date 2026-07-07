@extends('layouts.web.master')

@section('content')
    <div class="theme-inner-banner">
        <div class="opacity">
            <ul>
                <li><a href="{{ route('home') }}">Home</a></li>
                <li>/</li>
                <li>Payment Failed</li>
            </ul>
            <h1 class="breadcrumb-title">Payment Failed</h1>
        </div>
    </div>

    <div class="container text-center" style="padding:50px 0;">
        <h2 style="color:red;">Payment Failed!</h2>

        <p>
            Unfortunately, your payment could not be completed.
        </p>

        <p>
            Please try again or contact support if the amount was deducted.
        </p>

        <a href="{{ url()->previous() }}" class="btn btn-danger mt-3">
            Try Again
        </a>

        <a href="{{ route('home') }}" class="btn btn-secondary mt-3 ms-2">
            Go to Home
        </a>
    </div>
@endsection
