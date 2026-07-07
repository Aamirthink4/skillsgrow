@extends('layouts.admin.master')

@section('content')


<div class="form-container">
    <h2>Header Settings</h2>

    <form method="POST" action="{{ route('admin.header-settings.update') }}">
        @csrf
        @method('PUT')


        <div class="form-group">
            <label>Email:</label>
            <input type="email" name="email" value="{{ $setting->email }}">
        </div>

        <div class="form-group">
            <label>Phone:</label>
            <input type="text" name="phone" value="{{ $setting->phone }}">
        </div>

        <div class="form-group">
            <label>WhatsApp:</label>
            <input type="text" name="whatsapp" value="{{ $setting->whatsapp }}">
        </div>

        <div class="form-group">
            <label>Address:</label>
            <input type="text" name="address" value="{{ $setting->address }}">
        </div>

         <div class="form-group">
            <label>Working Hours:</label>
            <input type="text" name="working_hours" value="{{ $setting->working_hours }}" class="form-control">
        </div>

        <!-- <div class="form-group">
            <label>Social Title:</label>
            <input type="text" name="social_title" value="{{ $setting->social_title }}">
        </div> -->

        <div class="form-group">
            <label>
                    <input type="hidden" name="show_facebook" value="0">
                    <input type="checkbox" name="show_facebook" value="1" {{ $setting->show_facebook ? 'checked' : '' }}>
                    Show Facebook
                </label>
                <input type="url" name="facebook_url" value="{{ $setting->facebook_url }}" placeholder="Facebook URL">
            </div>

            <div class="form-group">
                <label>
                    <input type="hidden" name="show_twitter" value="0">
                    <input type="checkbox" name="show_twitter" value="1" {{ $setting->show_twitter ? 'checked' : '' }}>
                    Show Twitter
                </label>
                <input type="url" name="twitter_url" value="{{ $setting->twitter_url }}" placeholder="Twitter URL">
            </div>

            <div class="form-group">
                <label>
                    <input type="hidden" name="show_instagram" value="0">
                    <input type="checkbox" name="show_instagram" value="1" {{ $setting->show_instagram ? 'checked' : '' }}>
                    Show Instagram
                </label>
                <input type="url" name="instagram_url" value="{{ $setting->instagram_url }}" placeholder="Instagram URL">
            </div>

            <div class="form-group">
                <label>
                    <input type="hidden" name="show_linkedin" value="0">
                    <input type="checkbox" name="show_linkedin" value="1" {{ $setting->show_linkedin ? 'checked' : '' }}>
                    Show LinkedIn
                </label>
                <input type="url" name="linkedin_url" value="{{ $setting->linkedin_url }}" placeholder="LinkedIn URL">
            </div>

            <div class="form-group">
                <label>
                    <input type="hidden" name="show_youtube" value="0">
                    <input type="checkbox" name="show_youtube" value="1" {{ $setting->show_youtube ? 'checked' : '' }}>
                    Show Youtube
                </label>
                <input type="url" name="youtube_url" value="{{ $setting->youtube_url }}" placeholder="Youtube URL">
            </div>

             <!-- <div class="form-group">
        <label for="logo">Logo:</label><br>
        @if($setting->logo)
            <img src="{{ asset('storage/' . $setting->logo) }}" width="120" class="banner-preview"><br>
        @endif
        <input type="file" id="logo" name="logo">
    </div> -->

        <button type="submit">Save Settings</button>
    </form>
</div>

</body>
</html>
@endsection
