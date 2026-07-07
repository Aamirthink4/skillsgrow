<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Third Party Services
    |--------------------------------------------------------------------------
    |
    | This file is for storing the credentials for third party services such
    | as Mailgun, Postmark, AWS and more. This file provides the de facto
    | location for this type of information, allowing packages to have
    | a conventional file to locate the various service credentials.
    |
    */

    'postmark' => [
        'key' => env('POSTMARK_API_KEY'),
    ],

    'resend' => [
        'key' => env('RESEND_API_KEY'),
    ],

    'ses' => [
        'key' => env('AWS_ACCESS_KEY_ID'),
        'secret' => env('AWS_SECRET_ACCESS_KEY'),
        'region' => env('AWS_DEFAULT_REGION', 'us-east-1'),
    ],

    'slack' => [
        'notifications' => [
            'bot_user_oauth_token' => env('SLACK_BOT_USER_OAUTH_TOKEN'),
            'channel' => env('SLACK_BOT_USER_DEFAULT_CHANNEL'),
        ],
    ],

    'ccavenue' => [
    'merchant_id' => env('CCAVENUE_MERCHANT_ID'),
    'working_key' => env('CCAVENUE_WORKING_KEY'),
    'access_code' => env('CCAVENUE_ACCESS_CODE'),
    'redirect_url' => env('CCAVENUE_REDIRECT_URL'),
    'cancel_url' => env('CCAVENUE_CANCEL_URL'),
],

'ccavenue_webinar' => [
    'merchant_id' => env('WEBINAR_CCAVENUE_MERCHANT_ID'),
    'working_key' => env('WEBINAR_CCAVENUE_WORKING_KEY'),
    'access_code' => env('WEBINAR_CCAVENUE_ACCESS_CODE'),
    'redirect_url' => env('WEBINAR_CCAVENUE_REDIRECT_URL'),
    'cancel_url' => env('WEBINAR_CCAVENUE_CANCEL_URL'),

],



];
