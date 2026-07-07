@extends('layouts.web.master')
@section('meta_title', 'Enroll Now-- 3-6 month digital marketing courses')
@section('meta_description', 'Start your digital marketing career! Join 3-6 month courses, including weekend classes for students & working professionals. Learn, apply & succeed. Enroll now ')
@section('content')
<div class="form-wrapper wrapper">
    <h1 class="text-align-center">Registration Form For Digital Marketing Course</h1>
    <form action="{{ route('web.enroll.store') }}" method="POST">
        @csrf
        <!-- 3. COURSE SELECTION -->
        <h2 class="section-title-form course-title"> Course Selection</h2>

        <label class="course-label">Please Select the Course you Want to Apply For <span
                class="required-star">*</span>:</label>
        <div class="radio-group course-radio">
            <label class="radio-option"><input type="radio" name="course" value="Basic in Digital Marketing 3 Months" required> Basic in Digital Marketing [3
                Months]</label>
        </div>
        <div class="radio-group course-radio">
            <label class="radio-option"><input type="radio" name="course" value="Master in Digital Marketing 6 Months" required> Master in Digital Marketing [6
                Months]</label>
        </div>
        <div class="radio-group course-radio">
            <label class="radio-option"><input type="radio" name="course" value="Weekend Classes for Digital Marketing 6 Months" required> Weekend Classes for Digital Marketing [6 Months]</label>
        </div>

        <!-- OCCUPATION -->
        <h2 class="section-title-form occupation-title">Occupation</h2>

        <label class="occupation-label">Occupation <span class="required-star">*</span>:</label>
        <div class="radio-group occupation-radio">
            <label class="radio-option"><input type="radio" name="occupation" value="Student" required> Student</label>
            <label class="radio-option"><input type="radio" name="occupation" value="Working Professional" required> Working Professional</label>
        </div>

        <!-- 1. PERSONAL INFORMATION -->
        <h2 class="section-title-form personal-title">1. Personal Information</h2>

        <label class="candidate-label">Candidate Name <span class="required-star">*</span>:</label>
        <input type="text" name="candidate_name" id="candidate_name" class="input-text candidate-input" required>

        <label class="father-label">Father's Name <span class="required-star">*</span>:</label>
        <input type="text" name="father_name" id="father_name" class="input-text father-input" required>

        <div class="row personal-row">
            <div class="col-6 gender-col">
                <label class="gender-label">Gender <span class="required-star">*</span>:</label>
                <div class="radio-group gender-radio">
                    <label class="radio-option"><input type="radio" name="gender" value="Male" required> Male</label>
                    <label class="radio-option"><input type="radio" name="gender" value="Female" required> Female</label>
                    <label class="radio-option"><input type="radio" name="gender" value="Other" required> Other</label>
                </div>
            </div>
            <div class="col-6 dob-col">
                <label class="dob-label">DOB <span class="required-star">*</span>:</label>
                <input type="date" name="dob" id="dob" class="input-date dob-input" required onkeydown="return false" onpaste="return false">
            </div>

        </div>

        <div class="row contact-row">
            <div class="col-6 phone-col">
                <label class="phone-label">Phone <span class="required-star">*</span>:</label>
                <input type="tel"
                    name="phone"
                    id="phone"
                    class="input-tel phone-input"
                    pattern="[0-9]{10}"
                    maxlength="10"
                    inputmode="numeric"
                    required>
            </div>

            <div class="col-6 alt-phone-col">
                <label class="alt-phone-label">Alternative Phone:</label>
                <input type="tel"
                    name="alt_phone"
                    id="alt_phone"
                    class="input-tel alt-phone-input"
                    pattern="[0-9]{10}"
                    maxlength="10"
                    inputmode="numeric">

            </div>
        </div>

        <label class="email-label">Email <span class="required-star">*</span>:</label>
        <input type="email" name="email" id="email" class="input-email email-input" required>

        <label class="perm-address-label">Permanent Address <span class="required-star">*</span>:</label>
        <textarea rows="3" name="permanent_address" id="permanent_address" class="textarea perm-address-input" required></textarea>

        <div class="checkbox-group copy-address-group">
            <label class="checkbox-option"><input type="checkbox" id="copyAddress"> Same as Permanent</label>
        </div>

        <label class="present-address-label">Present Address <span class="required-star">*</span>:</label>
        <textarea rows="3" name="present_address" id="present_address" class="textarea present-address-input" required></textarea>

        <!-- 2. EDUCATIONAL INFORMATION -->
        <h2 class="section-title-form education-title">2. Educational Information</h2>

        <label class="qualification-label">Highest Qualification <span class="required-star">*</span>:</label>

        <div class="table-box qualification-table-box">
            <table class="qualification-table">
                <tr>
                    <th>Degree</th>
                    <th>Year</th>
                    <th>Status</th>
                </tr>
                <tr id="row-12th">
                    <input type="hidden" name="edu_twe_degree" value="12th">
                    <td value="12th">12th <span class="required-star">*</span></td>
                    <td><select name="edu_twe_year" id="edu_twe_year" class="select-year" required>
                            <option value="">Select Year</option>
                            <option value="2000">2000</option>
                            <option value="2001">2001</option>
                            <option value="2002">2002</option>
                            <option value="2003">2003</option>
                            <option value="2004">2004</option>
                            <option value="2005">2005</option>
                            <option value="2006">2006</option>
                            <option value="2007">2007</option>
                            <option value="2008">2008</option>
                            <option value="2009">2009</option>
                            <option value="2010">2010</option>
                            <option value="2011">2011</option>
                            <option value="2012">2012</option>
                            <option value="2013">2013</option>
                            <option value="2014">2014</option>
                            <option value="2015">2015</option>
                            <option value="2016">2016</option>
                            <option value="2017">2017</option>
                            <option value="2018">2018</option>
                            <option value="2019">2019</option>
                            <option value="2020">2020</option>
                            <option value="2021">2021</option>
                            <option value="2022">2022</option>
                            <option value="2023">2023</option>
                            <option value="2024">2024</option>
                            <option value="2025">2025</option>
                            <option value="2026">2026</option>
                        </select></td>
                    <td><select name="edu_twe_status" id="edu_twe_status" class="select-status" required>
                            <option value="">Select</option>
                            <option value="Appearing">Appearing</option>
                            <option value="Completed">Completed</option>
                        </select></td>
                </tr>

                <tr id="row-ug">
                    <input type="hidden" name="edu_ug_degree" value="Under Graduate">
                    <td>Under Graduate</td>
                    <td><select name="edu_ug_year" id="edu_ug_year" class="select-year">
                            <option value="">Select Year</option>
                            <option value="2000">2000</option>
                            <option value="2001">2001</option>
                            <option value="2002">2002</option>
                            <option value="2003">2003</option>
                            <option value="2004">2004</option>
                            <option value="2005">2005</option>
                            <option value="2006">2006</option>
                            <option value="2007">2007</option>
                            <option value="2008">2008</option>
                            <option value="2009">2009</option>
                            <option value="2010">2010</option>
                            <option value="2011">2011</option>
                            <option value="2012">2012</option>
                            <option value="2013">2013</option>
                            <option value="2014">2014</option>
                            <option value="2015">2015</option>
                            <option value="2016">2016</option>
                            <option value="2017">2017</option>
                            <option value="2018">2018</option>
                            <option value="2019">2019</option>
                            <option value="2020">2020</option>
                            <option value="2021">2021</option>
                            <option value="2022">2022</option>
                            <option value="2023">2023</option>
                            <option value="2024">2024</option>
                            <option value="2025">2025</option>
                            <option value="2026">2026</option>
                        </select></td>
                    <td><select name="edu_ug_status" id="edu_ug_status" class="select-status">
                            <option value="">Select</option>
                            <option value="Appearing">Appearing</option>
                            <option value="Completed">Completed</option>
                        </select></td>
                </tr>

                <tr id="row-pg">
                    <input type="hidden" name="edu_pg_degree" value="Post Graduate">
                    <td>Post Graduate</td>
                    <td><select name="edu_pg_year" id="edu_pg_year" class="select-year">
                            <option value="">Select Year</option>
                            <option value="2000">2000</option>
                            <option value="2001">2001</option>
                            <option value="2002">2002</option>
                            <option value="2003">2003</option>
                            <option value="2004">2004</option>
                            <option value="2005">2005</option>
                            <option value="2006">2006</option>
                            <option value="2007">2007</option>
                            <option value="2008">2008</option>
                            <option value="2009">2009</option>
                            <option value="2010">2010</option>
                            <option value="2011">2011</option>
                            <option value="2012">2012</option>
                            <option value="2013">2013</option>
                            <option value="2014">2014</option>
                            <option value="2015">2015</option>
                            <option value="2016">2016</option>
                            <option value="2017">2017</option>
                            <option value="2018">2018</option>
                            <option value="2019">2019</option>
                            <option value="2020">2020</option>
                            <option value="2021">2021</option>
                            <option value="2022">2022</option>
                            <option value="2023">2023</option>
                            <option value="2024">2024</option>
                            <option value="2025">2025</option>
                            <option value="2026">2026</option>
                        </select></td>
                    <td><select name="edu_pg_status" class="select-status">
                            <option value="">Select</option>
                            <option value="Appearing">Appearing</option>
                            <option value="Completed">Completed</option>
                        </select></td>
                </tr>
            </table>
        </div>

        <!-- 3. COURSE SELECTION -->
        <h3 class="batch-title">
            Select Batch Location
            <span class="required-star">*</span>
        </h3>

        <div class="batch-location-box">
            <div class="address-grid">
                @foreach($locations as $location)
                <label class="address-item">
                    <input type="radio"
                        name="address"
                        value="{{ $location->id }}">
                    <div>
                        <div class="address-title">{{ $location->name }}</div>
                        <div class="address-detail">{{ $location->address }}</div>
                    </div>
                </label>
                @endforeach
            </div>
        </div>


        <h3 class="batch-title">
            Select Batch/Slot
            <span class="required-star">*</span>
        </h3>

        <div class="modern-faq">

            @foreach($groupedBatches as $monthNumber => $monthBatches)

            @php
            $monthName = \Carbon\Carbon::create()->month($monthNumber)->format('F');
            $isActive = $monthNumber == $defaultMonth;
            @endphp

            <div class="faq-box {{ $isActive ? 'active' : '' }}">

                <div class="faq-header">
                    Select Batch - {{ $monthName }} {{ \Carbon\Carbon::parse($monthBatches->max('start_date'))->format('Y') }}
                    <span class="arrow"></span>
                </div>

                <div class="faq-body">
                    <table class="batch-table">
                        <tr>
                            <th>Select</th>
                            <th>Batch Name</th>
                            <th>Start Date</th>
                            <th>Days</th>
                            <th>Time</th>
                        </tr>

                        @foreach($monthBatches as $index => $batch)
                        <tr>
                            <td>
                                <label class="radio-to-checkbox">
                                    <input type="radio"
                                        name="batch_id"
                                        value="{{ $batch->id }}"
                                        required>
                                    <span class="checkmark"></span>
                                </label>
                            </td>
                            <td>{{ $batch->batch_name }}</td>
                            <td>{{ \Carbon\Carbon::parse($batch->start_date)->format('j F Y') }}</td>
                            <td>{{ $batch->days }}</td>
                            <td>{{ $batch->timing }}</td>
                        </tr>
                        @endforeach

                    </table>
                </div>

            </div>

            @endforeach

        </div>

        <!-- 4. ADDITIONAL INFORMATION -->
        <h2 class="section-title-form additional-title">4. Additional Information</h2>

        <h3 class="question-title">Q. Why do you want to join this course? <span class="required-star">*</span></h3>
        <textarea rows="3" name="why_join" class="textarea question-input" required></textarea>

        <h3 class="question-title">Q. How did you hear about us? <span class="required-star">*</span></h3>

        <div class="radio-group hear-radio">
            <label class="radio-option"><input type="radio" name="hear_about" value="Google" required> Google</label>
            <label class="radio-option"><input type="radio" name="hear_about" value="Social Media" required> Social Media</label>
            <label class="radio-option"><input type="radio" name="hear_about" value="Relatives" required> Relatives</label>
            <label class="radio-option"><input type="radio" name="hear_about" value="Other" required> Other</label>
        </div>

        <textarea rows="2" class="textarea other-input" name="other_specify_here" id="other_specify_here" placeholder="If Other, specify here"></textarea>

        <!-- 5. DECLARATION -->
        <h2 class="section-title-form declaration-title">5. Declaration <span class="required-star">*</span></h2>

        <div class="checkbox-group declaration-checkbox">
            <label class="checkbox-option"><input type="checkbox" required> I hereby declare that the information
                provided above is true and
                correct.</label>
        </div>
        <div class="checkbox-group declaration-checkbox">
            <label class="checkbox-option">
                <input type="checkbox" required>
                I acknowledge that a registration fee of ₹500 is required to proceed.
            </label>
        </div>

        <!-- <div class="row signature-row">
            <div class="col-6 signature-col">
                <label class="signature-label">Applicant Signature:</label>
                <div class="signature-box signature-box-input"></div>
            </div>

            <div class="col-6 date-col">
                <label class="date-label">Date:</label>
                <input type="text" class="input-text date-input" value="04-12-2025" readonly>
            </div>
        </div> -->
        <div class="button-center">
            <button type="submit" class="submit-btn small-btn">Save & Pay</button>
        </div>
    </form>
</div>

@endsection

<script>
    document.addEventListener('DOMContentLoaded', function() {
        document.getElementById('copyAddress').addEventListener('change', function() {
            let permanent = document.getElementById('permanent_address');
            let present = document.getElementById('present_address');

            if (this.checked) {
                present.value = permanent.value;
                present.setAttribute('readonly', true);
            } else {
                present.value = "";
                present.removeAttribute('readonly');
            }
        });

        const radios = document.getElementsByName("hear_about");
        const otherInput = document.getElementById("other_specify_here");

        radios.forEach(radio => {
            radio.addEventListener("change", function() {
                if (this.value === "Other") {
                    otherInput.disabled = false;
                    otherInput.focus();
                } else {
                    otherInput.value = "";
                    otherInput.disabled = true;
                }
            });
        });
    });
</script>
<script>
    document.addEventListener('DOMContentLoaded', function() {

        const activeBox = document.querySelector('.faq-box.active');
        if (activeBox) {
            activeBox.querySelector('.faq-body').style.display = 'block';
        }

        document.querySelectorAll('.faq-header').forEach(header => {
            header.addEventListener('click', function() {

                const box = this.closest('.faq-box');
                const body = box.querySelector('.faq-body');
                const isOpen = box.classList.contains('active');

                document.querySelectorAll('.faq-box').forEach(item => {
                    item.classList.remove('active');
                    item.querySelector('.faq-body').style.display = 'none';
                });

                if (!isOpen) {
                    box.classList.add('active');
                    body.style.display = 'block';
                }
            });
        });

    });
</script>
<script>
    document.addEventListener('DOMContentLoaded', function() {

        const form = document.querySelector('form');
        form.addEventListener('submit', function(e) {
            const checkedLocations = document.querySelectorAll('input[name="address"]:checked');
            if (checkedLocations.length === 0) {
                e.preventDefault();
                alert('Please select at least one batch location.');
                return false;
            }
        });

    });
</script>
<script>
    document.addEventListener('DOMContentLoaded', function() {

        let dobInput = document.getElementById('dob');

        let today = new Date();

        // subtract 15 years
        let minYear = today.getFullYear() - 15;

        let maxDate = new Date(minYear, today.getMonth(), today.getDate());

        // format YYYY-MM-DD
        let formattedDate = maxDate.toISOString().split('T')[0];

        dobInput.setAttribute('max', formattedDate);

    });
</script>
<script>
    document.addEventListener('DOMContentLoaded', function() {

        const phoneInput = document.getElementById('phone');

        phoneInput.addEventListener('input', function() {
            // remove non-numeric characters
            this.value = this.value.replace(/[^0-9]/g, '');

            // limit to 10 digits
            if (this.value.length > 10) {
                this.value = this.value.slice(0, 10);
            }
        });

    });
</script>
<script>
    document.addEventListener('DOMContentLoaded', function() {

        function restrictToDigits(inputId) {
            const input = document.getElementById(inputId);

            input.addEventListener('input', function() {
                this.value = this.value.replace(/[^0-9]/g, '');

                if (this.value.length > 10) {
                    this.value = this.value.slice(0, 10);
                }
            });
        }

        restrictToDigits('phone');
        restrictToDigits('alt_phone');

    });
</script>
<script>
    document.addEventListener('DOMContentLoaded', function() {

        const twelfthStatus = document.getElementById('edu_twe_status');
        const ugStatus = document.getElementById('edu_ug_status');

        const ugRow = document.getElementById('row-ug');
        const pgRow = document.getElementById('row-pg');

        function handleTwelfthChange() {
            if (twelfthStatus.value === 'Appearing') {
                ugRow.style.display = 'none';
                pgRow.style.display = 'none';
            } else {
                ugRow.style.display = '';
            }
        }

        function handleUGChange() {
            if (ugStatus.value === 'Appearing') {
                pgRow.style.display = 'none';
            } else if (ugStatus.value === 'Completed') {
                pgRow.style.display = '';
            }
        }

        // Event listeners
        twelfthStatus.addEventListener('change', function() {
            handleTwelfthChange();
            handleUGChange(); // reset PG logic
        });

        ugStatus.addEventListener('change', handleUGChange);

        // Initial load
        handleTwelfthChange();
        handleUGChange();

    });
</script>

<script>
    document.addEventListener('DOMContentLoaded', function() {

        const twelfthYear = document.getElementById('edu_twe_year');
        const ugYear = document.getElementById('edu_ug_year');
        const pgYear = document.getElementById('edu_pg_year');

        // Store original options
        const ugOptions = Array.from(ugYear.options);
        const pgOptions = Array.from(pgYear.options);

        // Filter UG based on 12th
        function filterUGYears() {
            const selectedYear = parseInt(twelfthYear.value);

            ugYear.innerHTML = '';

            ugOptions.forEach(option => {
                if (option.value === "") {
                    ugYear.appendChild(option.cloneNode(true));
                } else if (parseInt(option.value) >= selectedYear) {
                    ugYear.appendChild(option.cloneNode(true));
                }
            });

            // reset UG + PG
            ugYear.value = '';
            filterPGYears();
        }

        // Filter PG based on UG
        function filterPGYears() {
            const selectedYear = parseInt(ugYear.value);

            pgYear.innerHTML = '';

            pgOptions.forEach(option => {
                if (option.value === "") {
                    pgYear.appendChild(option.cloneNode(true));
                } else if (!isNaN(selectedYear) && parseInt(option.value) >= selectedYear) {
                    pgYear.appendChild(option.cloneNode(true));
                }
            });

            pgYear.value = '';
        }

        // Events
        twelfthYear.addEventListener('change', filterUGYears);
        ugYear.addEventListener('change', filterPGYears);

    });
</script>