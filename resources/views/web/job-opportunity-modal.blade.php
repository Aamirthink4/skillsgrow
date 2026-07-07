<div class="job-modal-overlay" id="jobModal">
    <div class="job-modal job-seeker">
        <span class="job-close">&times;</span>

        <div class="job-step step-1">
            <h3>Apply for Job</h3>
            <form id="jobForm">
                @csrf
                <div class="form-grid">
                    <input type="text" name="name" placeholder="Full Name" required>
                    <input type="text" name="phone" placeholder="Mobile Number" required>

                    <input type="email" name="email" placeholder="Enter your email (OTP will be sent here)"
                        class="full">

                    <select id="state" name="state_id" data-url="{{ url('/get-districts') }}" required>
                        <option value="">Select State</option>
                        @foreach (\App\Models\State::orderBy('name', 'asc')->get() as $state)
                            <option value="{{ $state->id }}">{{ $state->name }}</option>
                        @endforeach
                    </select>

                    <select id="district" name="district" required>
                        <option value="">Select District</option>
                    </select>

                    <select name="apply_for" class="full" required>
                        <option value="">Apply For</option>
                        <option value="SEO">SEO</option>
                        <option value="SMO">SMO</option>
                        <option value="Graphics">Graphics</option>
                        <option value="Video Editor">Video Editor</option>
                        <option value="SEO-TL">SEO – Team Lead</option>
                        <option value="SMO-TL">SMO – Team Lead</option>
                        <option value="Web Developer">Web Developer</option>
                        <option value="Web Designer">Web Designer</option>
                    </select>

                    <select name="experience" required>
                        <option value="">Total Experience</option>
                        <option value="0">0 (Fresher)</option>
                        <option value="0-6">0 – 6 Months</option>
                        <option value="1-2">1 – 2 Years</option>
                        <option value="2-3">2 – 3 Years</option>
                        <option value="3-4">3 – 4 Years</option>
                        <option value="5+">5+ Years</option>
                    </select>

                    <input type="number" name="last_salary" placeholder="Last Salary (₹ per month)">
                    <input type="number" name="expected_salary" placeholder="Expected Salary (₹ per month)"
                        class="full">
                </div>
                <button type="submit">Submit</button>
            </form>
        </div>

        <div class="job-step step-2 d-none">
            <h3>Verify OTP</h3>
            <p id="otpInfo" class="otp-success"></p>
            <input type="text" id="otp" placeholder="Enter OTP">
            <button type="button" id="verifyOtp">Verify OTP</button>
            <div style="text-align:center;margin-top:10px">
                <button type="button" id="resendOtp" disabled
                    style="background:#ccc;color:#000;width:auto;padding:6px 14px;border-radius:20px;font-size:13px">
                    Resend OTP (<span id="otpTimer">60</span>s)
                </button>
            </div>
        </div>

        <div class="job-step step-3 d-none">
            <h3>Upload Resume</h3>
            <form id="jobUploadForm" enctype="multipart/form-data">
                @csrf
                <input type="file" name="resume" required>
                <button type="submit">Submit Application</button>
            </form>
        </div>
    </div>
</div>




<script>
    $(document).ready(function() {

        let otpSeconds = 60;
        let otpInterval = null;

        function startOtpTimer() {
            clearInterval(otpInterval);
            otpSeconds = 60;
            $('#otpTimer').text(otpSeconds);

            $('#resendOtp').prop('disabled', true).css({
                background: '#ccc',
                color: '#000'
            }).html('Resend OTP (<span id="otpTimer">60</span>s)');

            otpInterval = setInterval(function() {
                otpSeconds--;
                $('#otpTimer').text(otpSeconds);

                if (otpSeconds <= 0) {
                    clearInterval(otpInterval);
                    $('#resendOtp').prop('disabled', false).css({
                        background: '#ff512f',
                        color: '#fff'
                    }).text('Resend OTP');
                }
            }, 1000);
        }

        let jobModal = $('#jobModal');
        let step1 = $('.step-1');
        let step2 = $('.step-2');
        let step3 = $('.step-3');

        $(document).on('click', '.job-opportunity-btn', function(e) {
            e.preventDefault();
            jobModal.fadeIn();
            resetSteps();
        });

        $('.job-close').on('click', function() {
            jobModal.fadeOut();
            resetSteps();
        });

        function resetSteps() {
            step1.removeClass('d-none');
            step2.addClass('d-none');
            step3.addClass('d-none');

            $('#jobForm')[0].reset();
            $('#jobUploadForm')[0].reset();

            $('#otp').val('');
            $('#otpInfo').text('');
            $('.job-error,.job-success').remove();

            clearInterval(otpInterval);
            $('#otpTimer').text('60');

            $('#resendOtp').prop('disabled', true).css({
                background: '#ccc',
                color: '#000'
            }).html('Resend OTP (<span id="otpTimer">60</span>s)');
        }

        $('#jobForm').on('submit', function(e) {
            e.preventDefault();
            $('.job-error').remove();

            $.ajax({
                url: "{{ route('otp.send') }}",
                type: "POST",
                data: $(this).serialize(),
                beforeSend: function() {
                    $('#jobForm button').text('Sending OTP...');
                },
                success: function(res) {
                    if (res.status) {
                        let email = $('input[name="email"]').val();
                        let maskedEmail = email.replace(/(.{2}).+(@.+)/, '$1****$2');

                        $('#otpInfo').text('An OTP has been sent to ' + maskedEmail)
                            .removeClass('job-error')
                            .addClass('otp-success');

                        step1.addClass('d-none');
                        step2.removeClass('d-none');
                        startOtpTimer();
                    } else {
                        showError(step1, res.message);
                    }
                },
                complete: function() {
                    $('#jobForm button').text('Submit');
                }
            });
        });

        $('#verifyOtp').on('click', function() {
            $('.job-error').remove();
            let otp = $('#otp').val();

            if (!otp) return showError(step2, 'OTP is required');
            if (otp.length !== 6) return showError(step2, 'Enter valid 6 digit OTP');

            $.ajax({
                url: "{{ route('otp.verify') }}",
                type: "POST",
                data: {
                    otp: otp,
                    phone: $('input[name="phone"]').val(),
                    _token: "{{ csrf_token() }}"
                },
                success: function(res) {
                    if (res.status === true) {
                        step2.addClass('d-none');
                        step3.removeClass('d-none');
                    } else {
                        showError(step2, res.message);
                    }
                },
                error: function() {
                    showError(step2, 'Server error, try again');
                }
            });
        });

        $('#resendOtp').on('click', function() {
            let btn = $(this);
            btn.prop('disabled', true).text('Sending...');

            $.ajax({
                url: "{{ route('otp.resend') }}",
                type: "POST",
                data: {
                    phone: $('input[name="phone"]').val(),
                    _token: "{{ csrf_token() }}"
                },
                success: function(res) {
                    if (res.status) {
                        $('#otpInfo').text('OTP has been sent again').addClass(
                            'otp-success');
                        startOtpTimer();
                    } else {
                        btn.prop('disabled', false).text('Resend OTP');
                        showError(step2, res.message);
                    }
                },
                error: function() {
                    btn.prop('disabled', false).text('Resend OTP');
                    showError(step2, 'Something went wrong');
                }
            });
        });

        $('#jobUploadForm').on('submit', function(e) {
            e.preventDefault();
            $('.job-error').remove();

            let btn = $('#jobUploadForm button');
            let formData = new FormData(this);
            formData.append('phone', $('input[name="phone"]').val());

            btn.text('Submitting...').prop('disabled', true);

            $.ajax({
                url: "{{ route('save.job-apportunity') }}",
                type: "POST",
                data: formData,
                contentType: false,
                processData: false,
                success: function(res) {
                    if (res.status) {
                        step3.append(
                            '<p class="job-success" style="color:green;text-align:center;margin-top:10px;">' +
                            res.message + '</p>');
                        setTimeout(function() {
                            jobModal.fadeOut();
                            resetSteps();
                            btn.text('Submit Application').prop('disabled', false);
                        }, 2000);
                    } else {
                        btn.prop('disabled', false).text('Submit Application');
                        showError(step3, res.message);
                    }
                },
                error: function() {
                    btn.prop('disabled', false).text('Submit Application');
                    showError(step3, 'Upload failed, try again');
                }
            });
        });

        function showError(step, message) {
            step.append('<p class="job-error">' + message + '</p>');
        }

        $('#state').on('change', function() {
            let stateId = $(this).val();
            let baseUrl = $(this).data('url');
            $('#district').html('<option value="">Loading...</option>');

            if (stateId) {
                $.get(baseUrl + '/' + stateId, function(data) {
                    let options = '<option value="">Select District</option>';
                    data.forEach(function(district) {
                        options +=
                            `<option value="${district.name}">${district.name}</option>`;
                    });
                    $('#district').html(options);
                });
            } else {
                $('#district').html('<option value="">Select District</option>');
            }
        });

    });
</script>
