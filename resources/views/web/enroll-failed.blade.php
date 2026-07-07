@extends('layouts.web.master')
@section('content')
    <div class="theme-inner-banner">
        <div class="opacity">
            <ul>
                <li><a href="{{ route('home') }}">Home</a></li>
                <li>/</a></li>
                <li>Failed</li>
            </ul>
            <h1 class="breadcrumb-title">Failed</h1>
        </div>
    </div>

    <div class="container text-center" style="padding:50px 0;">
        <h2 style="color:red;">Payment Failed!</h2>

        <p>
            Unfortunately your payment could not be completed.
        </p>

        <p>
            Please try again or contact support.
        </p>

        <a href="{{ url()->previous() }}" class="btn btn-danger mt-3">
            Try Again
        </a>
    </div>
@endsection
