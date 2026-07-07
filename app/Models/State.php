<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\State;

class State extends Model
{
    public function districts()
    {
        return $this->hasMany(District::class);
    }
}
