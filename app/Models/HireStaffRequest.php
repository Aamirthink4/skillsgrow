<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class HireStaffRequest extends Model
{
    protected $table = 'hire_staff_requests';
    public $timestamps = true;

   protected $fillable = [
        'company_name',
        'contact_person',
        'mobile',
        'email',
        'state',
        'district',
        'hiring_for',
        'experience',
        'openings',
        'address',
        'message',
        'otp',
        'otp_verified',
        'otp_sent_at',
        'otp_attempts'
    ];

    protected $casts = [
        'created_at' => 'datetime',
    ];
}
