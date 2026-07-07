<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\View;
use App\Models\HeaderSetting;
use App\Models\Brochure;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        View::composer('layouts.web.*', function ($view) {
            $view->with('header_setting', HeaderSetting::first());
            $view->with('brochure', Brochure::where('status', 1)->latest()->first());
        });
    }
}
