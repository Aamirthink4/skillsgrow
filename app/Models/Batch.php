<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Batch extends Model
{
        protected $fillable = ['batch_name','start_date','course','batch_month','days','timing','capacity','status'];
}
