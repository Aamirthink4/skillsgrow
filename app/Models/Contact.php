<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Contact;

class Contact extends Model
{
    protected $fillable = ['name','email','phone','message','course'];
}
