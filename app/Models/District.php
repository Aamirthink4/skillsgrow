<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\District;

class District extends Model
{
    public function state()
    {
        return $this->belongsTo(State::class);
    }
}
