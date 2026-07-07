<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\JobApplication;

    class JobApplication extends Model
    {
        protected $fillable = [
            'name',
            'phone',
            'email',
            'state',       
            'district',
            'apply_for',
            'experience',
            'last_salary',    
            'expected_salary',
            'otp',
            'otp_verified',
            'otp_sent_at',
            'otp_attempts',
            'resume'
        ];

        protected $casts = [
        'otp_sent_at' => 'datetime',
        'otp_verified' => 'boolean'
    ];
    }

    ?>
