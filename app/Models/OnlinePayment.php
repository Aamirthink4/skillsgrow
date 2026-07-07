<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class OnlinePayment extends Model
{
            protected $fillable = ['name','email','phone','course','amount','message','order_id','payment_status'];
}
