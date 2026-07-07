<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class BroucherDownload extends Model
{
    protected $table = 'brochure_downloads';
    protected $fillable = [
        'name',
        'email',
        'phone',
        'address'
    ];
}