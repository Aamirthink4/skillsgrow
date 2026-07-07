<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('header_settings', function (Blueprint $table) {
            $table->id();
             $table->string('email')->nullable();
            $table->string('phone')->nullable();
            $table->string('whatsapp')->nullable();
            $table->string('address')->nullable();
            $table->string('working_hours')->nullable();

            $table->boolean('show_facebook')->default(true);
            $table->string('facebook_url')->nullable();

            $table->boolean('show_twitter')->default(true);
            $table->string('twitter_url')->nullable();

            $table->boolean('show_instagram')->default(true);
            $table->string('instagram_url')->nullable();

            $table->boolean('show_linkedin')->default(true);
            $table->string('linkedin_url')->nullable();

            $table->boolean('show_youtube')->default(true);
            $table->string('youtube_url')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('header_settings');
    }
};
