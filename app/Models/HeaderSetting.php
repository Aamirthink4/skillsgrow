<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class HeaderSetting extends Model
{
    protected $fillable = ['email','phone','whatsapp','address','show_facebook','facebook_url','show_twitter','twitter_url','show_instagram','instagram_url','show_linkedin','linkedin_url','working_hours','show_youtube','youtube_url'];
}
