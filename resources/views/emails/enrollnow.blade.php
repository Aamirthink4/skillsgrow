<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>Registration Submitted</title>
<style>
  /* Lightweight responsive helpers (some clients ignore this) */
  @media only screen and (max-width:600px){
    .container { width:100% !important; padding:12px !important; }
    .two-col { display:block !important; width:100% !important; }
    .btn { width:100% !important; box-sizing:border-box; text-align:center; }
  }
</style>
</head>
<body style="margin:0; padding:0; font-family: Arial, Helvetica, sans-serif; background:#f4f6f8; -webkit-font-smoothing:antialiased;">
  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#f4f6f8; padding:20px;">
    <tr>
      <td align="center">
        <table role="presentation" class="container" width="620" cellpadding="0" cellspacing="0" style="width:100%; max-width:620px; background:#ffffff; border-radius:8px; overflow:hidden; box-shadow:0 2px 8px rgba(0,0,0,0.06);">
          
          <!-- Header -->
          <tr>
            <td style="background:#0b74de; padding:18px 20px; color:#ffffff;">
              <table role="presentation" width="100%">
                <tr>
                  <td style="font-size:18px; font-weight:700;">Student Registration Submitted</td>
                  <td align="right" style="font-size:18px; opacity:0.95;">Skills Grow</td>
                </tr>
              </table>
            </td>
          </tr>

          <!-- Body -->
          <tr>
            <td style="padding:18px 20px; color:#374151; font-size:15px; line-height:22px;">
              <p style="margin:0 0 12px 0;">Hi <strong>{{ $data['candidate_name'] }} </strong>,</p>

              <p style="margin:0 0 14px 0;">
                Thank you for registering with <strong>Skills Grow</strong>. We are pleased to inform you that your Student Registration Form has been <strong>successfully submitted</strong>.
              </p>


              <!-- Registration Summary -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="margin-top:14px; border:1px solid #eef2f7; border-radius:6px;">
                <tr>
                  <td style="padding:14px;">
                    <div style="font-size:14px; color:#111827; font-weight:700; margin-bottom:8px;">Registration Summary</div>

                    <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="font-size:14px; color:#374151;">
						 <tr>
                        <td style="padding:6px 0; color:#6b7280;">Course:</td>
                        <td style="padding:6px 0;">{{ $data['course'] }}</td>
                      </tr>
                      <tr>
                        <td style="width:170px; padding:6px 0; color:#6b7280;">Student Name:</td>
                        <td style="padding:6px 0;">{{ $data['candidate_name'] }} </td>
                      </tr>
                      <tr>
                        <td style="padding:6px 0; color:#6b7280;">Parent / Guardian:</td>
                        <td style="padding:6px 0;">{{ $data['father_name'] }}</td>
                      </tr>
                      <tr>
                        <td style="padding:6px 0; color:#6b7280;">Email:</td>
                        <td style="padding:6px 0;">{{ $data['email'] }}</td>
                      </tr>
                      <tr>
                        <td style="padding:6px 0; color:#6b7280;">Phone Number:</td>
                        <td style="padding:6px 0;">{{ $data['phone'] }}</td>
                      </tr>
             
                     <tr>
                        <td style="padding:6px 0; color:#6b7280;">Date of Submission:</td>
                        <td style="padding:6px 0;">{{ \Carbon\Carbon::now()->format('d-m-Y') }}</td>
                      </tr>
                    </table>

                  </td>
                </tr>
              </table>

              <p style="margin:14px 0 0 0; color:#6b7280; font-size:13px;">
                If you have any urgent questions, feel free to contact us at <strong>9711555224</strong> or <strong>info@skillsgrow.co.in</strong>.
              </p>

              <p style="margin:18px 0 0 0; color:#374151;">Thank you for choosing <strong>Skills Grow</strong>. We look forward to welcoming you!</p>

            </td>
          </tr>

          <!-- Footer -->
          <tr>
            <td style="background:#f8fafc; padding:14px 20px; text-align:center; color:#6b7280; font-size:13px;">
              Warm regards,<br>
              <strong>Skills Grow</strong><br>
              9711555224
              <div style="margin-top:8px; font-size:12px; color:#9aa4ad;">This is an automated message — please do not reply to this email.</div>
            </td>
          </tr>

        </table>

        <!-- Small legal / preferences -->
        <table role="presentation" width="620" cellpadding="0" cellspacing="0" style="max-width:620px; width:100%; margin-top:10px;">
          <tr>
            <td style="text-align:center; font-size:11px; color:#9aa4ad; padding:6px 8px;">
              If you believe you received this message in error, please contact admissions at <a href="mailto: info@skillsgrow.co.in" style="color:#0b74de; text-decoration:none;"> info@skillsgrow.co.in</a>.
            </td>
          </tr>
        </table>

      </td>
    </tr>
  </table>
</body>
</html>


