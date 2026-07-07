@extends('layouts.web.master')
@section('content')

<div id="wrapper">

    <!-- ICON -->
    <div class="icon-box">
        <img src="{{ asset('assets/images/thanks.png') }}" alt="Email Sent">
    </div>

    <!-- HEADING -->
    <h1>Thank you, enjoy!</h1>

    <!-- SUB HEADING -->
    <div class="subtitle">
        We've sent the download to your inbox.
    </div>

    <!-- BUTTON -->
    <a href="{{ route('home') }}" class="thank-btn">⬅ Back Home</a>

    <!-- FOOTER -->
    <div class="footer-text">
        If you have any issues <a href="contact.html">contact us</a>.
    </div>

</div>

@endsection

