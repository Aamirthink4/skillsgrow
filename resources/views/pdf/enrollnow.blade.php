<!doctype html>
<html lang="en">

<head>
  <meta charset="utf-8" />
  <title>Student Application Form</title>
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <style>
    /* Page */
    @page {
      margin: 30mm 15mm 20mm 15mm;
    }

    body {
      font-family: Arial, Helvetica, sans-serif;
      font-size: 12px;
      color: #000;
      margin: 0;
      padding: 0;
    }

    /* Container */
    .container {
      width: 100%;
      max-width: 700px;
      margin: 0 auto;
    }

    /* Header */
    .print-header {
      width: 100%;
      border-bottom: 1px solid #ddd;
      padding-bottom: 10px;
      margin-bottom: 12px;
      display: table;
    }

    .print-header .logo {
      display: table-cell;
      vertical-align: middle;
      width: 120px;
    }

    .print-header .company-info {
      display: table-cell;
      vertical-align: middle;
      padding-left: 10px;
    }

    .print-header .company-info .title {
      font-size: 16px;
      font-weight: bold;
      color: #11246B;
      margin-bottom: 4px;
    }

    .inline-list {
      list-style: none;
      padding: 0;
      margin: 0 0 0 8px;
      /* small space after text */
      display: inline-flex;
      /* KEY FIX */
      align-items: center;
    }

    .inline-list li {
      display: flex;
      align-items: center;
    }

    .inline-list li:not(:last-child)::after {
      content: "|";
      margin: 0 15px;
      /* equal spacing */
    }


    /* Section title */
    .section-title-form {
      color: #11246B;
      margin-top: 18px;
      padding-left: 8px;
      font-size: 16px;
      border-left: 5px solid #11246B;
      padding-top: 4px;
      padding-bottom: 4px;
    }

    /* Labels and values */
    .row {
      width: 100%;
      display: table;
      table-layout: fixed;
      margin-top: 6px;
    }

    .col-50 {
      display: table-cell;
      vertical-align: top;
      padding-right: 10px;
    }

    .label {
      font-size: 13px;
      color: #000;
      font-weight: 600;
      margin-bottom: 4px;
      display: block;
    }

    .value {
      font-size: 13px;
      margin-bottom: 6px;
      display: block;
    }

    /* Qualification & batch table */
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 8px;
    }

    table th,
    table td {
      text-align: left;
      padding: 6px 8px;
      border: 1px solid #ddd;
      font-size: 13px;
      vertical-align: top;
    }

    table th {
      background: #f7f7f7;
      font-weight: 700;
    }

    /* Declaration & signature */
    .declaration {
      margin-top: 8px;
    }

    .signature-row {
      width: 70%;
      display: table;
      table-layout: fixed;
      margin-top: 14px;
    }

    .signature-col {
      display: table-cell;
      vertical-align: top;
      width: 50%;
      padding-right: 10px;
    }

    .signature-box {
      border: 1px dashed #11246B;
      height: 60px;
      margin-top: 6px;
    }

    /* small misc */
    .muted {
      color: #666;
      font-size: 12px;
    }

    .course-item {
      margin-top: 6px;
      font-weight: 600;
    }

    .page-break {
      page-break-after: always;
    }
  </style>
</head>

<body>
  <div class="container">
    <!-- Header -->
    <div class="print-header">
      <div class="logo">
        <!-- update path or use base64 data URL -->
        <img src="{{ public_path('image/skillsgrow-logo.svg') }}" alt="Logo" style="max-width:110px; height:auto;">
      </div>
      <div class="company-info">
        <div class="title">SkillsGrow Training Institute</div>
        <div class="muted">
          Corporate Office: 3rd Floor, ALTF Mohan Cooperative - Plot No - A 26 Block B, New Delhi 110044<br>
          Training Center: Noida | Delhi | Gurgaon
         
        </div>
      </div>
    </div>

    <!-- 0. Mode & Occupation -->
    <div style="display: table; width:100%; table-layout: fixed;">
      <div style="display: table-cell; width:50%; vertical-align: top;">
        <h3 class="section-title-form">Course Selection</h3>
        <div class="label">Selected Course</div>
        <div class="value">{{ $info['course'] }}</div>
      </div>
      <div style="display: table-cell; width:50%; vertical-align: top;">
        <h3 class="section-title-form">Occupation</h3>
        <div class="label">Occupation</div>
        <div class="value">{{ $info['occupation'] }}</div>
      </div>
    </div>

    <!-- 1. Personal Information -->
    <h3 class="section-title-form">1. Personal Information</h3>
    <div class="row">
      <div class="col-50">
        <div class="label">Candidate Name</div>
        <div class="value">{{ $info['candidate_name'] }}</div>
      </div>
      <div class="col-50">
        <div class="label">Father's Name</div>
        <div class="value">{{ $info['father_name'] }}</div>
      </div>
    </div>

    <div class="row">
      <div class="col-50">
        <div class="label">Gender</div>
        <div class="value">{{ $info['gender'] }}</div>
      </div>
      <div class="col-50">
        <div class="label">DOB</div>
        <div class="value">{{ \Carbon\Carbon::parse($info['dob'])->format('d M Y') }}</div>
      </div>
    </div>

    <div class="row">
      <div class="col-50">
        <div class="label">Phone</div>
        <div class="value">{{ $info['phone'] }}</div>
      </div>
      <div class="col-50">
        <div class="label">Alternative Phone</div>
        <div class="value">{{ $info['alt_phone'] ?? '' }}</div>
      </div>
    </div>

    <div class="row">
      <div class="col-50">
        <div class="label">Email</div>
        <div class="value">{{ $info['email'] }}</div>
      </div>
    </div>

    <div class="row">
      <div class="col-50">
        <div class="label">Permanent Address</div>
        <div class="value">{{ $info['permanent_address'] }}</div>
      </div>
      <div class="col-50">
        <div class="label">Present Address</div>
        <div class="value">{{ $info['present_address'] }}</div>
      </div>
    </div>

    <!-- 2. Educational Information -->
    <h3 class="section-title-form">2. Educational Information</h3>
    <div class="label">Highest Qualification</div>
    <table>
      <thead>
        <tr>
          <th>Degree</th>
          <th>Year</th>
          <th>Status</th>
        </tr>
      </thead>
      <tbody>
        @if(!empty($info['edu_twe_year']))
        <tr>
          <td>{{ $info['edu_twe_degree'] }}</td>
          <td>{{ $info['edu_twe_year'] }}</td>
          <td>{{ $info['edu_twe_status'] }}</td>
        </tr>
        @endif
        @if(!empty($info['edu_ug_year']))
        <tr>
          <td>{{ $info['edu_ug_degree'] }}</td>
          <td>{{ $info['edu_ug_year'] }}</td>
          <td>{{ $info['edu_ug_status'] }}</td>
        </tr>
        @endif
        @if(!empty($info['edu_pg_year']))
        <tr>
          <td>{{ $info['edu_pg_degree'] }}</td>
          <td>{{ $info['edu_pg_year'] }}</td>
          <td>{{ $info['edu_pg_status'] }}</td>
        </tr>
        @endif
      </tbody>
    </table>

    <div class="label" style="margin-top:8px;">Your Batch Preferences</div>
    <table>
      <thead>
        <tr>
          <th>Batch Name</th>
          <th>Start From</th>
          <th>Days</th>
          <th>Time</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>{{ $info->batch->batch_name }}</td>
          <td>{{ \Carbon\Carbon::parse($info->batch->start_date)->format('d M Y') }}</td>
          <td>{{ $info->batch->days }}</td>
          <td>{{ $info->batch->timing }}</< /td>
        </tr>
      </tbody>
    </table>

    <!-- 4. Additional Info -->
    <h3 class="section-title-form">4. Additional Information</h3>
    <div class="label">Q. Why do you want to join this course?</div>
    <div class="value">{{ $info['why_join'] }}</div>

    <div class="label">Q. How did you hear about us?</div>
    <div class="value">{{ $info['hear_about'] }}</div>
    @if(!empty($info['other_specify_here']))
    <div class="label">If Other, Specify Here</div>
    <div class="value">{{ $info['other_specify_here'] }}</div>
    @endif

    <!-- 5. Declaration -->
    <h3 class="section-title-form">5. Declaration</h3>
    <div class="declaration">
      <div class="value">I hereby declare that the information provided above is true and correct.</div>
    </div>

    <div class="signature-row">
      <div class="signature-col">
        <div class="label">Applicant Signature</div>
        <div class="signature-box"></div>
      </div>
      <div class="signature-col">
        <div class="label">Date</div>
        <div class="value">{{ \Carbon\Carbon::now()->format('d M Y') }}</div>
      </div>
    </div>

  </div>
</body>

</html>