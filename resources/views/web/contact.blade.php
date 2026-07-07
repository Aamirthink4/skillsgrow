@extends('layouts.web.master')
@section('meta_title', 'Connect with SkillsGrow at its training centres')
@section('meta_description',
'Feel free to connect with SkillsGrow! Visit any of our conveniently located training
centres and experience world-class learning. Get in touch today')
@section('schema')
@verbatim
<script type="application/ld+json">
    {
        "@context": "https://schema.org",
        "@graph": [{
                "@type": "ContactPage",
                "@id": "https://skillsgrow.co.in/contact-us/#contactpage",
                "name": "Contact Us",
                "url": "https://skillsgrow.co.in/contact-us",
                "isPartOf": {
                    "@type": "WebSite",
                    "name": "SkillsGrow Training Institute",
                    "url": "https://skillsgrow.co.in"
                },
                "inLanguage": "en"
            },
            {
                "@type": "Organization",
                "@id": "https://skillsgrow.co.in/#organization",
                "name": "SkillsGrow Training Institute",
                "url": "https://skillsgrow.co.in",
                "logo": "https://skillsgrow.co.in/assets/images/logo/skillsgrow-header.svg",
                "contactPoint": [{
                    "@type": "ContactPoint",
                    "telephone": "+919711555224",
                    "contactType": "general inquiries",
                    "email": "enquiry@skillsgrow.co.in",
                    "contactOption": "TollFree",
                    "availableLanguage": "English"
                }]
            },
            {
                "@type": "LocalBusiness",
                "@id": "https://skillsgrow.co.in/#local business",
                "name": "SkillsGrow Training Institute",
                "address": {
                    "@type": "PostalAddress",
                    "streetAddress": "Sector 63, GF-1 A202 Block A",
                    "addressLocality": "Noida",
                    "addressRegion": "UP",
                    "postalCode": "201301",
                    "addressCountry": "IN"
                },
                "telephone": "+919711555224",
                "email": "enquiry@skillsgrow.co.in",
                "url": "https://skillsgrow.co.in"
            }
        ]
    }
</script>
@endverbatim
@endsection
@section('content')
<!--
                               =============================================
                                Theme Inner Banner
                               ==============================================
                               -->
<div class="theme-inner-banner">
    <div class="opacity">
        <ul>
            <li><a href="{{ route('home') }}">Home</a></li>
            <li>/</a></li>
            <li>Contact</li>
        </ul>
        <h1 class="breadcrumb-title">Contact</h1>
    </div> <!-- /.opacity -->
</div> <!-- /.theme-inner-banner -->



<!--
                               =============================================
                                Contact Us Page
                               ==============================================
                               -->
<div class="contact-page">
    <div class="container">

        <div class="contact-form-wrapper">
            <div class="row d-flex">
                <div class="col-md-6 col-xs-12 col-12 order-xs-2 form-outer form-left">
                    <h3 style="margin-bottom: 20px;">Feel Free to Contact Us</h3>
                    <p class="goggle-map" width="">
                        <iframe
                            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3505.5047672815417!2d77.28911597416378!3d28.524543988978756!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x390ce71cc997882d%3A0x5d08eecea4bf92d6!2sCoworking%20Space%20In%20Mohan%20Cooperative%20Industrial%20Estate%20%7C%20alt.f%20coworking%20Delhi!5e0!3m2!1sen!2sin!4v1765274759924!5m2!1sen!2sin"
                            width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy"
                            referrerpolicy="no-referrer-when-downgrade"></iframe>

                    </p>
                </div>
                <div class="col-md-6 col-xs-12 col-12 order-xs-1 form-outer form-right" style="margin-top:36px;">
                    <div class="theme-form-style-one">
                        <h3>Request for Contact</h3>
                        <form method="POST" action="{{ route('web.contact.submit') }}" class="form-validation"
                            autocomplete="off">
                            @csrf
                            <div class="single-input">
                                <!-- <label>full name</label> -->
                                <input type="text" placeholder="Enter name" name="name" required>
                            </div>
                            <div class="single-input">
                                <!-- <label>Mobile Number</label> -->
                                <input type="tel" pattern="[0-9]{10}" maxlength="10" placeholder="Enter phone"
                                    name="phone" required>
                            </div>
                            <div class="single-input">
                                <!-- <label>email address</label> -->
                                <input type="email" placeholder="Enter email" name="email" required>
                            </div>
							   <div class="single-input form-group">
					<select name="course" required>
						<option value="">Select Course</option>
						<option value="Digital Marketing">Digital Marketing</option>
						<option value="Information Technology (IT)">Information Technology</option>
					</select>
                            </div>
                            <div class="single-input">
                                <!-- <label>Enter your query</label> -->
                                <textarea placeholder="Enter Your Query" name="message"></textarea>
                            </div>
							<div class="d-flex align-items-start" style="display: flex;
    align-items: baseline;
    gap: 6px;"  >
					<input type="checkbox" name="consent" class="" id="consentCheckbox" required>
					<label class="form-check-label ms-2" for="consentCheckbox">
						I hereby authorize to send notifications on SMS/ Messages/ Promotional/ informational messages.
					</label>
				</div>
                            <input type="submit" value="Get request" class="theme-solid-button theme-button">
                        </form>
                    </div> <!-- /.theme-form-style-one -->
                </div> <!-- /.col- -->


            </div> <!-- /.row -->
        </div> <!-- /.contact-form-wrapper -->
    </div> <!-- /.container -->

    <div class="contact-validation-markup">
        <!--Contact Form Validation Markup -->
        <!-- Contact alert -->
        <div class="alert-wrapper" id="alert-success">
            <div id="success">
                <button class="closeAlert"><i class="fa fa-times" aria-hidden="true"></i></button>
                <div class="wrapper">
                    <p>Your message was sent successfully.</p>
                </div>
            </div>
        </div> <!-- End of .alert-wrapper -->
        <div class="alert-wrapper" id="alert-error">
            <div id="error">
                <button class="closeAlert"><i class="fa fa-times" aria-hidden="true"></i></button>
                <div class="wrapper">
                    <p>Sorry!Something Went Wrong.</p>
                </div>
            </div>
        </div> <!-- End of .alert-wrapper -->
    </div> <!-- /.contact-validation-markup -->
</div> <!-- /.contact-page -->


<section class="corporate-office-section" style="margin-top: 10px; margin-bottom: 10px;background-color: #f4f4f4;">
    <h2 class="section-title" style="text-align: center; font-weight: bold; margin-bottom: 20px;">Registered Office
    </h2>
    <div class="container">
        <div class="office-card" style="width:100%;">
            <p style="font-weight: 600; font-size: 16px; margin-bottom: 10px;text-align:center;">
                <i class="fa fa-map-marker" style="color: #f44336; margin-right: 8px;"></i>
                AltF Mohan Cooperative – Plot No A 26, Block B, 3rd Floor TR-319, New Delhi, Delhi 110044
            </p>
            <!-- Contact Row -->
            <div style="display:flex; justify-content:center; align-items:center; 
            gap:30px; flex-wrap:wrap; text-align:center;">

                <!-- Phone -->
                <div style="display:flex; align-items:center; gap:8px; min-width:200px; justify-content:center;">
                    <i class="fa fa-phone" style="color:#4CAF50;"></i>
                    <a href="tel:+919711555224" style="color:#000; text-decoration:none;">
                        +91 9711555224
                    </a>
                </div>

                <!-- Email 1 -->
                <div style="display:flex; align-items:center; gap:8px; min-width:250px; justify-content:center;">
                    <i class="fa fa-envelope" style="color:#2196F3;"></i>
                    <a href="mailto:enquiry@skillsgrow.co.in"
                        style="color:#000; text-decoration:none; word-break:break-word;">
                        enquiry@skillsgrow.co.in
                    </a>
                </div>

                <!-- Email 2 -->
                <div style="display:flex; align-items:center; gap:8px; min-width:250px; justify-content:center;">
                    <i class="fa fa-envelope" style="color:#2196F3;"></i>
                    <a href="mailto:admission@skillsgrow.co.in"
                        style="color:#000; text-decoration:none; word-break:break-word;">
                        admission@skillsgrow.co.in
                    </a>
                </div>

            </div>
        </div>
    </div>
</section>

<section class="centers-section" style="margin-top:0;">
    <h2 class="section-title" style="margin-top:0;">Our Training Centers</h2>
    <p class="section-subtitle">Visit us at any of our conveniently located centers for world-class
        training</p>
    <div class="container">
        <div class="center-wrapper row p-0">

            <!-- Center 1 -->
            <div class="center-card ">
                <div class="card-header">Sector 63, Noida (Delhi-NCR)</div>
                <div class="card-body">
                    <div class="info-line"><i class="fa fa-map-marker" style="color: #f44336; margin-right: 8px;"></i>
                        GF-3 A-201, Block-A, Sector 63, Noida, UP, Pin- 201301</div>
                    <div class="info-line"><a href="tel:+919711555224"><i class="fa fa-phone"></i> +91 9711555224</a>
                    </div>
                    <div class="info-line"><a href="https://wa.me/919711555226">
                            <i class="fab fa-whatsapp"></i> +91 9711555226
                        </a>
                    </div>
                    <div class="info-line"><a href="mailto:enquiry@skillsgrow.co.in"><i class="fa fa-envelope"></i>
                            enquiry@skillsgrow.co.in</a></div>
                    <div class="info-line"><a href="mailto:admission@skillsgrow.co.in"><i class="fa fa-envelope"></i>
                            admission@skillsgrow.co.in</a></div>
                </div>
            </div>

            <!-- Center 2 -->
            <div class="center-card ">
                <div class="card-header">Sector 63, Noida (Delhi-NCR)</div>
                <div class="card-body">
                    <div class="info-line"><i class="fa fa-map-marker"
                            style="color: #f44336; margin-right: 8px;"></i> GF-1 A-202, Block-A, Sector 63, Noida, UP,
                        Pin- 201301</div>
                    <div class="info-line"><a href="tel:+919711555224"><i class="fa fa-phone"></i> +91 9711555224</a>
                    </div>
                    <div class="info-line"><a href="https://wa.me/919711555226">
                            <i class="fab fa-whatsapp"></i> +91 9711555226
                        </a>
                    </div>
                    <div class="info-line"><a href="mailto:enquiry@skillsgrow.co.in"><i class="fa fa-envelope"></i>
                            enquiry@skillsgrow.co.in</a></div>
                    <div class="info-line"><a href="mailto:admission@skillsgrow.co.in"><i class="fa fa-envelope"></i>
                            admission@skillsgrow.co.in</a></div>

                </div>
            </div>

            <div class="center-card ">
                <div class="card-header">New Delhi</div>
                <div class="card-body">
                    <div class="info-line"><i class="fa fa-map-marker"
                            style="color: #f44336; margin-right: 8px;"></i> AltF Mohan Cooperative – Plot No A 26, Block B, 3rd Floor TR-319, New Delhi, Delhi 110044</div>
                    <div class="info-line"><a href="tel:+919711555224"><i class="fa fa-phone"></i> +91 9711555224</a>
                    </div>
                    <div class="info-line"><a href="https://wa.me/919711555226">
                            <i class="fab fa-whatsapp"></i> +91 9711555226
                        </a>
                    </div>
                    <div class="info-line"><a href="mailto:enquiry@skillsgrow.co.in"><i class="fa fa-envelope"></i>
                            enquiry@skillsgrow.co.in</a></div>
                    <div class="info-line"><a href="mailto:admission@skillsgrow.co.in"><i class="fa fa-envelope"></i>
                            admission@skillsgrow.co.in</a></div>

                </div>
            </div>

        </div>
    </div>

</section>
<!-- <section class="offices-section" style="margin-bottom:50px;background-color: #f4f4f4;">
        <h2 class="section-title">Our Offices</h2>
        <p class="section-subtitle">Visit us or get in touch with our team at either of our locations</p>
        <div class="container">
            <div class="office-wrapper row">


                <div class="office-card">
                    <h3>Registered Office</h3>
                    <p><i class="fa fa-map-marker" style="color: #f44336; margin-right: 8px;"></i> 3rd Floor, ALTF Mohan
                        Cooperative - Plot No - A
                        26, Block B, New Delhi, Delhi 110044</p>

                    <div class="info-line"><a href="tel:+919711555224">
                            <i class="fa fa-phone"></i>
                            <span>+91 9711555224</span></a>
                    </div>

                    <div class="info-line"><a href="mailto:Enquiry@skillsgrow.co.in">
                            <i class="fa fa-envelope"></i>
                            <span>Enquiry@skillsgrow.co.in</span></a>
                    </div>
                    <div class="info-line"><a href="mailto:admission@skillsgrow.co.in"><i class="fa fa-envelope"></i>
                            admission@skillsgrow.co.in</a></div>
                </div>


                <div class="office-card">
                    <h3>Corporate Office</h3>
                    <p><i class="fa fa-map-marker" style="color: #f44336; margin-right: 8px;"></i> GF-3 A-202, Block-A,
                        Sector 63, Noida, UP, Pin- 201301</p>

                    <div class="info-line"><a href="tel:+919711555224">
                            <i class="fa fa-phone"></i>
                            <span>+91 9711555224</span></a>
                    </div>

                    <div class="info-line"><a href="mailto:Enquiry@skillsgrow.co.in">
                            <i class="fa fa-envelope"></i>
                            <span>Enquiry@skillsgrow.co.in</span></a>
                    </div>
                    <div class="info-line"><a href="mailto:admission@skillsgrow.co.in"><i class="fa fa-envelope"></i>
                            admission@skillsgrow.co.in</a></div>
                </div>

            </div>
        </div>

    </section> -->


<!-- Our Centers -->


@endsection