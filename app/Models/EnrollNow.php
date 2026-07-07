<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Batch;

class EnrollNow extends Model
{
    protected $fillable = [
        'mode',
        'occupation',
        'candidate_name',
        'father_name',
        'gender',
        'dob',
        'phone',
        'amount',
        'alt_phone',
        'email',
        'permanent_address',
        'present_address',
        'course',
        'batch_id',
        'batch_location',
        'why_join',
        'hear_about',
        'other_specify_here',
        'edu_twe_degree',
        'edu_twe_year',
        'edu_twe_status',
        'edu_ug_degree',
        'edu_ug_year',
        'edu_ug_status',
        'edu_pg_degree',
        'edu_pg_year',
        'edu_pg_status',
        'payment_status',
        'order_id',
        'payment_response'

    ];

    public function batch()
    {
        return $this->belongsTo(Batch::class);
    }

    public function getLocationNamesAttribute()
    {
        $ids = json_decode($this->batch_location, true);

        if (!$ids || !is_array($ids)) {
            return '-';
        }

        return BatchLocation::whereIn('id', $ids)
            ->pluck('name')
            ->implode(', ');
    }


    protected $casts = [
        'batch_location' => 'array',
    ];
}
