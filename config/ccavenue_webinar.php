<?php

return [

    'merchant_id' => env('WEBINAR_CCAVENUE_MERCHANT_ID'),
    'access_code' => env('WEBINAR_CCAVENUE_ACCESS_CODE'),
    'working_key' => env('WEBINAR_CCAVENUE_WORKING_KEY'),

    'url' => env('WEBINAR_CCAVENUE_MODE') === 'live'
        ? 'https://secure.ccavenue.com/transaction/transaction.do?command=initiateTransaction'
        : 'https://test.ccavenue.com/transaction/transaction.do?command=initiateTransaction',

];
