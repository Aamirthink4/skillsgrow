<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class WebinarRegistration extends Model
{
    use HasFactory;
    
    protected $fillable = [
        'order_id',
        'name',
        'email',
        'phone',
        'course',
        'address',
        'amount',
        'payment_status',
        'transaction_id',
        'payment_response',
    ];

    protected $casts = [
        'payment_response' => 'array',
    ];
}
