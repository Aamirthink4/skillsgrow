<?php

use App\Http\Controllers\ProfileController;
use Illuminate\Support\Facades\Route;

use App\Http\Controllers\Admin\DashboardController;
use App\Http\Controllers\Admin\BannerController;
use App\Http\Controllers\Admin\AboutUsController;
use App\Http\Controllers\Admin\BatchLocationController;
use App\Http\Controllers\Admin\BatchMonthController;
use App\Http\Controllers\Admin\BatchController;
use App\Http\Controllers\Admin\NewsController;
use App\Http\Controllers\Admin\HeaderSettingController;
use App\Http\Controllers\Admin\PlacementController;
use App\Http\Controllers\Admin\BlogsController;
use App\Http\Controllers\Admin\CoursesController;
use App\Http\Controllers\Admin\AdminJobApplicationController;
use App\Http\Controllers\Admin\AdminHireStaffController;
use App\Http\Controllers\Admin\WebinarAdminController;
use App\Http\Controllers\Admin\BrochureController;
use App\Http\Controllers\Admin\BrochureDownloadAdminController;
use App\Http\Controllers\Admin\EnquiryAdminController;

use App\Http\Controllers\Web\HomeController;
use App\Http\Controllers\Web\AboutController;
use App\Http\Controllers\Web\ContactController;
use App\Http\Controllers\Web\EnrollNowController;
use App\Http\Controllers\Web\PlacementWebController;
use App\Http\Controllers\Web\AdvancedController;
use App\Http\Controllers\Web\WeekendController;
use App\Http\Controllers\Web\MasterController;
use App\Http\Controllers\Web\BlogController;
use App\Http\Controllers\Web\FacultyWebController;
use App\Http\Controllers\Web\BrochureDownloadController;
use App\Http\Controllers\Web\WebinarController;
use App\Http\Controllers\Web\WebinarPaymentController;
use App\Http\Controllers\Web\EnquiryWebController;

use App\Http\Controllers\Admin\FacultyController;

use App\Http\Controllers\Web\ItCourseController;
use App\Http\Controllers\Admin\ApplyNowController;
use App\Http\Controllers\Admin\AdminContactController;
use App\Http\Controllers\Admin\OnlinePaymentAdminController;
use App\Http\Controllers\Web\OnlinePaymentController;
use App\Http\Controllers\Web\CcavenueController;
use App\Http\Controllers\Web\CcavenueOnlinePaymentController;
use App\Http\Controllers\Web\JobApplicationController;
use App\Http\Controllers\Web\LocationController;

Route::get('/optimize', function () {
    \Artisan::call('optimize:clear');
    return 'All caches cleared!';
});


Route::get('/clear', function () {
    \Artisan::call('config:clear');
    \Artisan::call('cache:clear');
    \Artisan::call('config:cache');
    return 'Config and cache cleared!';
});

Route::get('storage-link', function () {

    Artisan::call('storage:link');

    return 'Storage link created successfully.';
})->name('storage-link');

Route::get('/', function () {
    return view('welcome');
});

Route::get('/', [HomeController::class, 'index'])->name('home');
Route::get('about-us', [AboutController::class, 'index'])->name('web.about');
Route::get('about', function () {
    return redirect()->route('web.about');
});
Route::get('contact-us', [ContactController::class, 'index'])->name('web.contact');
Route::post('/contact-submit', [ContactController::class, 'submit'])->name('web.contact.submit');
Route::get('/thank-you', function () {
    return view('web.thankyou');
})->name('web.thankyou');
Route::get('enroll-now', [EnrollNowController::class, 'index'])->name('web.enroll.now');
Route::post('/enroll/store', [EnrollNowController::class, 'store'])->name('web.enroll.store');
Route::get('placement', [PlacementWebController::class, 'index'])->name('web.placement');
Route::get('basic-in-digital-marketing', [AdvancedController::class, 'index'])->name('web.advanced');
Route::get('master-in-digital-marketing', [MasterController::class, 'index'])->name('web.master');
Route::get('weekend-classes-for-digital-marketing', [WeekendController::class, 'index'])->name('web.weekend');
Route::get('blog', [BlogController::class, 'index'])->name('web.blog');
Route::get('what-is-digital', [BlogController::class, 'index']);
Route::get('diploma-in-digital-marketing', [BlogController::class, 'index']);
Route::get('master-in-demanding-skills-with-the-best-digital-marketing-training-institute-in-noida', [BlogController::class, 'index']);
Route::get('digital-marketing', [BlogController::class, 'index']);
Route::get('things-about-digital-marketing', [BlogController::class, 'index']);
Route::get('category/digital-services', [BlogController::class, 'index']);
Route::get('online-payment', [OnlinePaymentController::class, 'index'])->name('web.online.payment');
Route::post('online-payment/store', [OnlinePaymentController::class, 'store'])->name('web.online.store');
Route::get('/ccavenue-online-payment/pay/{id}', [CcavenueOnlinePaymentController::class, 'pay'])
    ->name('ccavenueOnlinePayment.pay');
Route::post('/ccavenue-online-payment/response', [App\Http\Controllers\Web\CcavenueOnlinePaymentController::class, 'response'])
    ->name('ccavenueOnlinePayment.response');
Route::get('/payment/failed', function () {
    return view('payment.failed');
})->name('payment.failed');
Route::post('/brochure-enquiry', [BrochureDownloadController::class,'store'])->name('brochure.enquiry');
Route::post('/enquiry-submit',[EnquiryWebController::class,'store'])->name('enquiry.submit');
Route::get('/webinar', [WebinarController::class,'index'])->name('webinar.form');
Route::post('/webinar', [WebinarController::class,'store'])->name('webinar.store');
Route::view('/webinar-thankyou', 'web.webinar-thankyou')->name('web.webinar-thankyou');

Route::get('/webinar/pay/{id}', [WebinarPaymentController::class, 'pay'])
    ->name('webinar.pay');

Route::post('/webinar/payment-response', [WebinarPaymentController::class, 'response'])
    ->name('webinar.payment.response');


// Route::view('/webinar-success', 'web.webinar.success')
//     ->name('webinar.success');
Route::get('/webinar-success', function () {
    return view('webinar.success');
})->name('webinar.success');

Route::get('/payment-failed', function () {
    return view('webinar.failed');
})->name('payment.failed');


Route::post('/job/send-otp', [JobApplicationController::class, 'sendOtp'])->name('otp.send');
Route::post('/job/verify-otp', [JobApplicationController::class, 'verifyOtp'])->name('otp.verify');
Route::post('/job/resend-otp', [JobApplicationController::class, 'resendOtp'])->name('otp.resend');
Route::post('/job/save', [JobApplicationController::class, 'submitApplication'])->name('save.job-apportunity');


Route::get('/ccavenue/pay/{id}', [CcavenueController::class, 'pay'])
    ->name('ccavenue.pay');
Route::post('/ccavenue/response', [App\Http\Controllers\Web\CcavenueController::class, 'response'])
    ->name('ccavenue.response');

Route::get('/enroll/success', function () {
    return view('web.enroll-success');
})->name('web.enroll.success');

Route::get('/enroll/failed', function () {
    return view('web.enroll-failed');
})->name('web.enroll.failed');

// Route::post('/ccavenue/success', [CcavenueController::class, 'success'])
//     ->name('ccavenue.success');

Route::post('/ccavenue/failure', [CcavenueController::class, 'failure'])
    ->name('ccavenue.failure');

Route::get('/blog/{slug}', [BlogController::class, 'detail'])->name('web.blog-details');
Route::get('enroll-now-it', [EnrollNowController::class, 'indexit'])->name('web.enroll.it');
Route::get('faculty', [FacultyWebController::class, 'index'])->name('web.faculty');
Route::get('web-designing', [ItCourseController::class, 'webDesigning'])->name('web.designing');
Route::get('php', [ItCourseController::class, 'php'])->name('web.php');
Route::get('java', [ItCourseController::class, 'java'])->name('web.java');
Route::get('privacy', [HomeController::class, 'privacy'])->name('web.privacy');
Route::get('terms', [HomeController::class, 'terms'])->name('web.terms');
Route::get('refund', [HomeController::class, 'refund'])->name('web.refund');
Route::get('/get-districts/{state}', [LocationController::class, 'getDistricts'])
    ->name('get.districts');
Route::post('/hire-staff-submit', [LocationController::class, 'store'])
    ->name('hire.staff.submit');

Route::post('/hire-staff-verify-otp', [LocationController::class, 'verifyOtp'])
    ->name('hire.staff.verifyOtp');

Route::post('/hire-staff-resend-otp', [LocationController::class, 'resendOtp'])
    ->name('hire.staff.resendOtp');

Route::prefix('admin')->name('admin.')->group(function () {
    
    Route::get('/dashboard',[DashboardController::class,'index'])->middleware(['auth','verified'])->name('dashboard');

    Route::resource('banners', BannerController::class);
    Route::resource('abouts', AboutUsController::class);
    Route::resource('batch-months', BatchMonthController::class);
    Route::resource('batch-locations', BatchLocationController::class);
    Route::resource('batches', BatchController::class);
    Route::resource('news', NewsController::class);
    Route::get('/header-settings', [HeaderSettingController::class, 'index'])->name('header-settings.index');
    Route::put('/header-settings', [HeaderSettingController::class, 'update'])->name('header-settings.update');
    Route::resource('placements', PlacementController::class);
    Route::resource('blogs', BlogsController::class);
    Route::resource('courses', CoursesController::class);
    Route::resource('faculties', FacultyController::class);
    Route::get('/apply-now-details', [ApplyNowController::class, 'index'])->name('apply-now-details.index');
    Route::get('/export-apply-now', [ApplyNowController::class, 'exportExcel'])->name('apply-now.export');
    Route::delete('apply-now/{id}', [ApplyNowController::class, 'destroy'])->name('apply-now.destroy');

    Route::get('/online-payment-details', [OnlinePaymentAdminController::class, 'index'])->name('online-payment-details.index');
    Route::get('/export-online-payment', [OnlinePaymentAdminController::class, 'exportExcel'])->name('online-payment.export');
    Route::delete('online-payment/{id}', [OnlinePaymentAdminController::class, 'destroy'])->name('online-payment.destroy');
    Route::get('/contact-us', [AdminContactController::class, 'index'])->name('contact-us.index');
    Route::get('/export-contact-us', [AdminContactController::class, 'exportExcel'])->name('contact-us.export');
    Route::get('/job-applications', [AdminJobApplicationController::class, 'index'])->name('job.applications');
    Route::get('/job-application/export',[AdminJobApplicationController::class, 'export'])->name('job.applications.export');
    Route::get('/staff-hire', [AdminHireStaffController::class, 'index'])->name('staff.hire');
    Route::get('/job-applications/export',[AdminHireStaffController::class, 'export'])->name('hire.staff.requests.export');
    Route::get('webinars-export',[WebinarAdminController::class,'export'])->name('webinars.export');
    Route::resource('webinars', WebinarAdminController::class);
    Route::resource('brochures', BrochureController::class);
    Route::get('/brochure-downloads',[BrochureDownloadAdminController::class,'index'])->name('brochure-download.index');
    Route::delete('/brochure-download/{id}',[BrochureDownloadAdminController::class,'destroy'])->name('brochure-download.destroy');
    Route::get('/enquiries', [EnquiryAdminController::class, 'index'])->name('enquiries.index');
    Route::delete('/enquiries/{id}', [EnquiryAdminController::class, 'destroy'])->name('enquiries.destroy');

});

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__ . '/auth.php';
