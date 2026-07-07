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
        Schema::create('enroll_nows', function (Blueprint $table) {
            $table->id();
              $table->string('mode');
            $table->string('occupation');
            $table->string('candidate_name');
            $table->string('father_name');
            $table->string('gender');
            $table->date('dob');
            $table->string('phone');
            $table->string('alt_phone')->nullable();
            $table->string('email');
            $table->text('permanent_address');
            $table->text('present_address');
            $table->string('edu_twe_degree');
            $table->string('edu_twe_year');
            $table->string('edu_twe_status');
            $table->string('edu_ug_degree')->nullable();
            $table->string('edu_ug_year')->nullable();
            $table->string('edu_ug_status')->nullable();
            $table->string('edu_pg_degree')->nullable();
            $table->string('edu_pg_year')->nullable();
            $table->string('edu_pg_status')->nullable();
            $table->string('course');
            $table->unsignedBigInteger('batch_id');
            $table->foreign('batch_id')->references('id')->on('batches')->onDelete('cascade');
            $table->text('why_join');
            $table->string('hear_about');
            $table->text('other_specify_here')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('enroll_nows');
    }
};
