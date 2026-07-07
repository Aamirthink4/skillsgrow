<!DOCTYPE html>
<html>
<head>
    <title>Webinar Registration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- SweetAlert -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>

/* ===== GLOBAL ===== */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family: Arial, sans-serif;
    background:#f4f6f9;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:15px;
}

/* ===== FORM CONTAINER ===== */
.form-box{
    width:100%;
    max-width:480px;
    background:#fff;
    padding:25px;
    border-radius:14px;
    box-shadow:0 6px 20px rgba(0,0,0,0.08);
    position:relative; /* add this */
}

/* ===== HEADER ===== */
.header-flex{
    display:flex;
    align-items:center;
    gap:12px;
    margin-bottom:20px;
}

.logo img{
    height:36px;
}

.header-title{
    font-size:22px;
    font-weight:bold;
}

/* ===== COUNTDOWN ===== */
.countdown{
    text-align:center;
    font-weight:600;
    color:#e63946;
    margin-bottom:15px;
}

/* ===== LABELS ===== */
label{
    font-size:14px;
    font-weight:600;
    margin-top:14px;
    display:block;
}

label span{
    color:red;
}

/* ===== INPUTS ===== */
input,
select,
textarea{
    width:100%;
    padding:12px;
    margin-top:6px;
    border:1px solid #ccc;
    border-radius:7px;
    font-size:14px;
    outline:none;
    transition:.2s;
}

input:focus,
select:focus,
textarea:focus{
    border-color:#28a745;
}

textarea{
    height:90px;
}

/* ===== ERROR TEXT ===== */
.error{
    color:red;
    font-size:13px;
    margin-top:3px;
}

/* ===== BUTTON ===== */
button{
    width:100%;
    padding:14px;
    margin-top:20px;
    background:#28a745;
    color:#fff;
    border:none;
    border-radius:7px;
    font-size:16px;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    background:#218838;
}

.close-form{
    position:absolute;
    top:12px;
    right:16px;
    font-size:28px;
    text-decoration:none;
    color:#999;
    font-weight:bold;
    transition:.2s;
}

.close-form:hover{
    color:#e63946;
}

/* ===== MOBILE RESPONSIVE ===== */
@media(max-width:500px){

    .form-box{
        padding:20px 15px;
    }

    .header-title{
        font-size:18px;
    }

    .logo img{
        height:30px;
    }
}

</style>
</head>

<body>

<div class="form-box">

    <!-- SUCCESS POPUP -->
    @if(session('success'))
    <script>
        Swal.fire({
            icon:'success',
            title:'Registration Successful',
            text:'Check your email for confirmation'
        });
    </script>
    @endif

    <!-- HEADER -->
    <div class="header-flex">
        <a href="{{ route('home') }}" class="close-form">&times;</a>
        <div class="logo">
            <img src="{{ asset('assets/images/logo/skillsgrow-header.svg') }}">
        </div>
        <div class="header-title">Webinar Registration</div>
    </div>

    <!-- COUNTDOWN -->
    <div class="countdown" id="countdown"></div>

    <!-- FORM -->
    <form method="POST" action="{{ route('webinar.store') }}">
        @csrf

        <label>Full Name <span>*</span></label>
        <input type="text" name="name" value="{{ old('name') }}">
        @error('name') <div class="error">{{ $message }}</div> @enderror

        <label>Email Address <span>*</span></label>
        <input type="email" name="email" value="{{ old('email') }}">
        @error('email') <div class="error">{{ $message }}</div> @enderror

        <label>Phone Number <span>*</span></label>
        <input type="tel" name="phone" id="phone"  maxlength="10"
               pattern="[0-9]{10}" value="{{ old('phone') }}">
        <div id="phoneError" class="error"></div>
        @error('phone') <div class="error">{{ $message }}</div> @enderror

        <label>Interested Course <span>*</span></label>
        <select name="course">
            <option value="">Select Course</option>
            <option value="Digital Marketing"
                {{ old('course')=='Digital Marketing'?'selected':'' }}>
                Digital Marketing
            </option>
            <option value="IT"
                {{ old('course')=='IT'?'selected':'' }}>
                Information Technology (IT)
            </option>
        </select>
        @error('course') <div class="error">{{ $message }}</div> @enderror

        <label>Address <span>*</span></label>
        <textarea name="address">{{ old('address') }}</textarea>
        @error('address') <div class="error">{{ $message }}</div> @enderror

        <button type="submit">Register Now</button>

    </form>

</div>

<!-- COUNTDOWN SCRIPT -->
<script>
var webinarDate = new Date("February 15, 2026 18:00:00").getTime();

setInterval(function(){
    var now = new Date().getTime();
    var diff = webinarDate - now;

    if(diff <= 0){
        document.getElementById("countdown").innerHTML = "Webinar Started";
        return;
    }

    var d = Math.floor(diff/(1000*60*60*24));
    var h = Math.floor((diff%(1000*60*60*24))/(1000*60*60));
    var m = Math.floor((diff%(1000*60*60))/(1000*60));

    document.getElementById("countdown").innerHTML =
        "Starts In: "+d+" Days "+h+" Hours "+m+" Min";
},1000);
</script>
<script>
document.getElementById("phone").addEventListener("input", function(){

    let phone = this.value.replace(/\D/g,''); // numbers only
    this.value = phone;

    let error = document.getElementById("phoneError");

    if(phone.length > 0 && phone.length !== 10){
        error.innerHTML = "Phone number must be 10 digits";
    }else{
        error.innerHTML = "";
    }
});
</script>

</body>
</html>
