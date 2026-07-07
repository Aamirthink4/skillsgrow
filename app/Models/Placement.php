<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Placement extends Model
{
        protected $fillable = ['name','job_profile','package','company','image','status'];
}
