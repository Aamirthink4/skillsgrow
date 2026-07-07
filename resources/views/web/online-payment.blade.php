@extends('layouts.web.master')
@section('meta_title', 'Online payment is available for SkillsGrow courses')
@section('meta_description',
    'Take admission in SkillsGrow courses easily! Online payment is available, making it simple
    and secure to start learning and boost your career today. Pay now')
@section('content')
    <div class="payment">
        <div class="container">
            <div class="modal-wrapper-payment">
                <div class=" form-outer form-right">
                    <!-- <span class="modal-close">&times;</span> -->
                    <div class="theme-form-style-one " style="padding:0;">
                        <h2>Pay Online</h2>
                        <form method="POST" action="{{ route('web.online.store') }}" class="form-validation"
                            autocomplete="off">
                            @csrf
                            <div class="single-input">
                                <label>Name*</label>
                                <input type="text" placeholder="Enter Full Name" name="name" required>
                            </div>
                            <div class="single-input">
                                <label>Email* </label>
                                <input type="email" placeholder="Enter Email" name="email" required>
                            </div>
                            <div class="single-input">
                                <label>Phone*</label>
                                <input type="tel" pattern="[0-9]{10}" maxlength="10" placeholder="Enter Phone"
                                    name="phone" required>
                            </div>
                            <div class="single-input">
                                <label for="course">Select Course*</label>
                                <select name="course" id="course" required>
                                    <option value="" placeholder="Select Course">Select Course </option>

                                    <option value="Advanced in Digital Marketing 3 Months">Advanced in Digital Marketing
                                    </option>
                                    <option value="Master in Digital Marketing 6 Months">Master in Digital Marketing
                                    </option>
                                    <option value="Weekend Classes for Digital Marketing 6 Months">Weekend Classes for
                                        Digital
                                        Marketing</option>
                                    <option value="Web Designing 6 Months">IT - Web Designing </option>
                                    <option value="PHP 6 Months">IT - PHP - Web Development </option>
                                    <option value="JAVA 6 Months">IT - JAVA Full Stack </option>
                                    <option value="other">IT - Other </option>


                                </select>
                            </div>
                            {{-- <div class="single-input">
                                <label>Amount*</label>
                                <input type="number" placeholder="Enter Amount" name="amount" id="amount"
                                    min="1" required>
                            </div> --}}
                            <div class="single-input">
                                <label>Amount*</label>
                                <input type="number" placeholder="Enter Amount" name="amount" id="amount" required>
                                <small id="amountError" style="color:red; display:none;">
                                    Minimum amount must be ₹1
                                </small>
                            </div>



                            <div class="single-input" id="otherFields" style="display:none;">
                                <label>Purpose</label>
                                <textarea placeholder="Purpose" name="message"></textarea>
                            </div>
                            <input type="submit" value="Pay" class="theme-solid-button theme-button">
                        </form>
                    </div>
                </div>


            </div>
        </div>
    </div>
    <script>
        const courseSelect = document.getElementById('course');
        const amountInput = document.getElementById('amount');
        const otherFields = document.getElementById('otherFields');
        const amountError = document.getElementById('amountError');
        const form = document.querySelector('form');

        // Course change logic
        courseSelect.addEventListener('change', function() {

            if (this.value === 'other') {
                otherFields.style.display = 'block';
            } else {
                otherFields.style.display = 'none';
            }

            // Do NOT force amount to 1
            amountInput.value = '';
            amountError.style.display = 'none';
        });

        // Amount validation while typing
        amountInput.addEventListener('input', function() {
            const value = Number(this.value);

            if (this.value === '') {
                amountError.style.display = 'none';
                return;
            }

            if (value < 1) {
                amountError.style.display = 'block';
            } else {
                amountError.style.display = 'none';
            }
        });

        // Final validation on submit
        form.addEventListener('submit', function(e) {
            const value = Number(amountInput.value);

            if (!amountInput.value || value < 1) {
                amountError.style.display = 'block';
                e.preventDefault();
            }
        });
    </script>

    {{-- <script>
        const courseSelect = document.getElementById('course');
        const amountInput = document.getElementById('amount');
        const otherFields = document.getElementById('otherFields');

        courseSelect.addEventListener('change', function() {

            // Show / hide other field
            if (this.value === 'other') {
                otherFields.style.display = 'block';
            } else {
                otherFields.style.display = 'none';
            }

            // Set minimum amount when course selected
            if (this.value !== '') {
                amountInput.value = 1; // default minimum
            } else {
                amountInput.value = '';
            }
        });

        // Prevent entering less than 1 manually
        amountInput.addEventListener('input', function() {
            if (this.value < 1) {
                this.value = 1;
            }
        });
    </script> --}}



    {{-- <script>
        document.getElementById('course').addEventListener('change', function() {
            const otherFields = document.getElementById('otherFields');

            if (this.value === 'other') {
                otherFields.style.display = 'block';
            } else {
                otherFields.style.display = 'none';
            }
        });
    </script> --}}



@endsection
