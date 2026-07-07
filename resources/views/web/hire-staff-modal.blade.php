<div class="job-modal-overlay" id="hireModal">
    <div class="job-modal">
        <span class="job-close">&times;</span>

        <div class="job-step step-1">
            <h3>Instant Staffing From SkillsGrow</h3>

            <form id="hireForm">
                @csrf
                <div class="form-grid">

                    <input type="text" name="company_name" placeholder="Company Name" required>
                    <input type="text" name="contact_person" placeholder="HR / Contact Person" required>

                    <input type="text" name="mobile" placeholder="Mobile Number" required>
                    <input type="email" name="email" placeholder="Official Email (OTP will be sent here)" required>

                    <select id="state_id" name="state_id" data-url="{{ url('/get-districts') }}" required>
                        <option value="">Select State</option>
                        @foreach (\App\Models\State::orderBy('name', 'asc')->get() as $state)
                            <option value="{{ $state->id }}">{{ $state->name }}</option>
                        @endforeach
                    </select>

                    <select id="district_id" name="district" required>
                        <option value="">Select District</option>
                    </select>

                    <!-- Address BELOW state & district -->
                    <textarea name="address" placeholder="Company Address" rows="3" class="full" required></textarea>

                    <select name="hiring_for" required>
                        <option value="">Hiring For</option>
                        <option value="seo_executive">SEO Executive</option>
                        <option value="smo_executive">SMO Executive</option>
                        <option value="web_developer">Web Developer</option>
                        <option value="web_designer">Web Designer</option>
                        <option value="video_editor">Video Editor</option>
                    </select>

                    <select name="experience" required>
                        <option value="">Experience Required</option>
                        <option value="fresher">Fresher</option>
                        <option value="0–1">0–1 Year</option>
                        <option value="1–2">1–2 Years</option>
                        <option value="2–3">2–3 Years</option>
                        <option value="3–4">3–4 Years</option>
                        <option value="5+">5+ Years</option>
                    </select>

                    <input type="number" name="openings" placeholder="Number of Openings">
                    <textarea name="message" placeholder="Any specific requirements or message (optional)" rows="3"></textarea>

                </div>

                <button type="submit">Submit</button>
            </form>
        </div>

        <div class="job-step step-2 d-none">
            <h3>Verify OTP</h3>

            <p id="otpExpiredText" style="text-align:center;font-size:14px;color:red;margin-bottom:10px;display:none;">
                OTP expired
            </p>

            <p id="otpInf" class="otp-success"></p>

            <input type="text" id="hire_otp" placeholder="Enter OTP" maxlength="6" inputmode="numeric">

            <button type="button" id="verifyOtpBtn">Verify OTP</button>

            <div style="text-align:center;margin-top:10px;">
                <button type="button" id="resendOtpBtn" disabled
                    style="background:#ccc;color:#000;width:auto;padding:6px 14px;border-radius:20px;font-size:13px">
                    Resend OTP (60s)
                </button>
            </div>
        </div>

    </div>
</div>


<script>
    $.ajaxSetup({
        headers: {
            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
        }
    });

    let storedEmail = '';
    let otpSeconds = 60;
    let otpInterval = null;

    $(function() {

        const modal = $('#hireModal');

        $('.hire-staff-btn').on('click', function(e) {
            e.preventDefault();
            modal.fadeIn();
        });

        $('.job-close').on('click', function() {
            modal.fadeOut();
            resetSteps();
        });

        function startOtpTimer() {
            clearInterval(otpInterval);
            otpSeconds = 60;

            $('#resendOtpBtn')
                .prop('disabled', true)
                .css({
                    background: '#ccc',
                    color: '#000'
                })
                .text(`Resend OTP (${otpSeconds}s)`);

            otpInterval = setInterval(function() {
                otpSeconds--;
                $('#resendOtpBtn').text(`Resend OTP (${otpSeconds}s)`);

                if (otpSeconds <= 0) {
                    clearInterval(otpInterval);
                    $('#resendOtpBtn')
                        .prop('disabled', false)
                        .css({
                            background: '#ff512f',
                            color: '#fff'
                        })
                        .text('Resend OTP');
                }
            }, 1000);
        }

        window.resetSteps = function() {
            $('.step-1').removeClass('d-none').show();
            $('.step-2').addClass('d-none');

            $('#hireForm')[0].reset();
            $('#hire_otp').val('');

            $('#otpSuccessMsg').remove();
            $('#otpErrorMsg').remove();
            $('#otpExpiredText').hide();

            clearInterval(otpInterval);

            otpSeconds = 60;
            $('#resendOtpBtn')
                .prop('disabled', true)
                .css({
                    background: '#ccc',
                    color: '#000'
                })
                .text('Resend OTP (60s)');
        };

        $('#state_id').on('change', function() {
            let stateId = $(this).val();
            let baseUrl = $(this).data('url');

            $('#district_id').html('<option value="">Loading...</option>');

            if (stateId) {
                $.get(baseUrl + '/' + stateId, function(data) {
                    let options = '<option value="">Select District</option>';
                    data.forEach(function(district) {
                        options +=
                            `<option value="${district.name}">${district.name}</option>`;
                    });
                    $('#district_id').html(options);
                });
            } else {
                $('#district_id').html('<option value="">Select District</option>');
            }
        });

        $('#hireForm').on('submit', function(e) {
            e.preventDefault();

            $.ajax({
                url: "{{ route('hire.staff.submit') }}",
                type: "POST",
                data: $(this).serialize(),
                success: function(res) {
                    if (res.status) {
                        storedEmail = res.email;

                        $('.step-1').hide();
                        $('.step-2').removeClass('d-none').show();

                        $('#otpInf')
                            .text(res.message + ' to ' + res.email)
                            .addClass('otp-success')
                            .show();

                        startOtpTimer();
                    } else {
                        alert(res.message);
                    }
                },
                error: function(xhr) {
                    if (xhr.status === 419) {
                        alert('Session expired. Please refresh the page.');
                        return;
                    }

                    if (xhr.status === 422 && xhr.responseJSON?.errors) {
                        let firstKey = Object.keys(xhr.responseJSON.errors)[0];
                        alert(xhr.responseJSON.errors[firstKey][0]);
                        return;
                    }

                    alert('Something went wrong. Please try again.');
                }
            });
        });

        $('#verifyOtpBtn').on('click', function() {
            let otp = $('#hire_otp').val().trim();

            if (otp.length !== 6) {
                alert('Please enter 6 digit OTP');
                return;
            }

            $.post("{{ route('hire.staff.verifyOtp') }}", {
                otp: otp,
                email: storedEmail,
                _token: "{{ csrf_token() }}"
            }, function(res) {

                $('#otpExpiredText').hide();

                if (res.status) {

                    if (!$('#otpSuccessMsg').length) {
                        $('.step-2').prepend(
                            `<p id="otpSuccessMsg" style="text-align:center;font-size:14px;color:#28a745;margin-bottom:10px;">${res.message}</p>`
                        );
                    } else {
                        $('#otpSuccessMsg').text(res.message);
                    }

                    setTimeout(function() {
                        modal.fadeOut();
                        resetSteps();
                        $('#otpSuccessMsg').remove();
                    }, 2000);

                } else {
                    if (res.message === 'OTP expired') {
                        $('#otpExpiredText').show();
                    } else {
                        alert(res.message);
                    }
                }
            }).fail(function() {
                alert('Something went wrong. Please try again.');
            });
        });

        $('#resendOtpBtn').on('click', function() {
            if (!storedEmail) {
                alert('Email not found');
                return;
            }

            $('#resendOtpBtn')
                .prop('disabled', true)
                .css({
                    background: '#ccc',
                    color: '#000'
                });

            $.post("{{ route('hire.staff.resendOtp') }}", {
                email: storedEmail,
                _token: "{{ csrf_token() }}"
            }, function(res) {

                if (res.status) {
                    $('#otpExpiredText').hide();
                    $('#otpErrorMsg').remove();
                    $('#otpSuccessMsg').remove();
                    $('#hire_otp').val('').focus();
                    startOtpTimer();
                    alert(res.message);
                } else {
                    $('#resendOtpBtn')
                        .prop('disabled', false)
                        .css({
                            background: '#ff512f',
                            color: '#fff'
                        });
                    alert(res.message);
                }
            }).fail(function() {
                $('#resendOtpBtn')
                    .prop('disabled', false)
                    .css({
                        background: '#ff512f',
                        color: '#fff'
                    });
                alert('Unable to resend OTP. Try again.');
            });
        });

    });
</script>
