<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <title>Payment Receipt</title>

    <style>
        body {
            font-family: DejaVu Sans, sans-serif;
            font-size: 14px;
            color: #333;
            margin: 0;
            padding: 0;
        }

        /* OUTER BORDER */
        .receipt-wrapper {
            border: 2px solid #0b74de;
            margin: 20px;
        }

        /* HEADER */
        .header {
            background: #0b74de;
            padding: 15px;
            color: #fff;
        }

        .logo {
            width: 100% !important;
            height: auto;
            display: block;
        }


        /* CONTENT */
        .container {
            padding: 20px;
        }

        .title {
            font-size: 20px;
            margin-bottom: 15px;
            color: #0b74de;
        }

        /* TABLE */
        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            text-align: left;
            background: #f5f7fa;
            padding: 10px;
            width: 35%;
            border: 1px solid #ddd;
        }

        td {
            padding: 10px;
            border: 1px solid #ddd;
        }

        .status-success {
            color: green;
            font-weight: bold;
        }

        /* FOOTER */
        .footer {
            margin-top: 30px;
            text-align: center;
            font-size: 12px;
            color: #777;
        }
    </style>
</head>

<body>

    <div class="receipt-wrapper">

        <!-- HEADER -->
        <div class="header">
            <table width="100%">
                <tr>
                    <td style="vertical-align: middle;">
                        <img src="{{ public_path('assets/logo.png') }}" class="logo img-fluid w-100">
                    </td>
                </tr>
            </table>
        </div>

        <!-- CONTENT -->
        <div class="container">

            <div class="title">Payment Receipt</div>

            <table>
                <tr>
                    <th>Registration No</th>
                    <td>{{ $enroll->registration_no }}</td>
                </tr>
                <tr>
                    <th>Candidate Name</th>
                    <td>{{ $enroll->candidate_name }}</td>
                </tr>
                <tr>
                    <th>Father Name</th>
                    <td>{{ $enroll->father_name }}</td>
                </tr>
                <tr>
                    <th>Gender</th>
                    <td>{{ ucfirst($enroll->gender) }}</td>
                </tr>
                <tr>
                    <th>Date of Birth</th>
                    <td>{{ \Carbon\Carbon::parse($enroll->dob)->format('d M Y') }}</td>
                </tr>
                <tr>
                    <th>Occupation</th>
                    <td>{{ $enroll->occupation }}</td>
                </tr>
                <tr>
                    <th>Email</th>
                    <td>{{ $enroll->email }}</td>
                </tr>
                <tr>
                    <th>Mobile</th>
                    <td>{{ $enroll->phone }}</td>
                </tr>
                <tr>
                    <th>Alternate Mobile</th>
                    <td>{{ $enroll->alt_phone ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>Permanent Address</th>
                    <td>{{ $enroll->permanent_address }}</td>
                </tr>
                <tr>
                    <th>Present Address</th>
                    <td>{{ $enroll->present_address }}</td>
                </tr>
                <tr>
                    <th>12th Degree</th>
                    <td>{{ $enroll->edu_twe_degree }}</td>
                </tr>
                <tr>
                    <th>12th Passing Year</th>
                    <td>{{ $enroll->edu_twe_year }}</td>
                </tr>
                <tr>
                    <th>12th Status</th>
                    <td>{{ ucfirst($enroll->edu_twe_status) }}</td>
                </tr>
                <tr>
                    <th>UG Degree</th>
                    <td>{{ $enroll->edu_ug_degree ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>UG Year</th>
                    <td>{{ $enroll->edu_ug_year ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>UG Status</th>
                    <td>{{ $enroll->edu_ug_status ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>PG Degree</th>
                    <td>{{ $enroll->edu_pg_degree ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>PG Year</th>
                    <td>{{ $enroll->edu_pg_year ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>PG Status</th>
                    <td>{{ $enroll->edu_pg_status ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>Course Name</th>
                    <td>{{ $enroll->course }}</td>
                </tr>
                <tr>
                    <th>Batch</th>
                    <td>{{ $enroll->batch->batch_name ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>Why Join</th>
                    <td>{{ $enroll->why_join }}</td>
                </tr>
                <tr>
                    <th>Heard About Us</th>
                    <td>{{ $enroll->hear_about }}</td>
                </tr>
                <tr>
                    <th>Other Reference</th>
                    <td>{{ $enroll->other_specify_here ?? 'N/A' }}</td>
                </tr>
                <tr>
                    <th>Order ID</th>
                    <td>{{ $enroll->order_id }}</td>
                </tr>
                <tr>
                    <th>Amount Paid</th>
                    <td>₹ {{ number_format($enroll->amount ?? 0, 2) }}</td>
                </tr>
                <tr>
                    <th>Payment Status</th>
                    <td class="status-success">
                        {{ strtoupper($enroll->payment_status) }}
                    </td>
                </tr>
                <tr>
                    <th>Date</th>
                    <td>{{ $enroll->created_at->format('d M Y') }}</td>
                </tr>

            </table>

            <div class="footer">
                This is a system generated receipt.<br>
                © {{ date('Y') }} SkillsGrow
            </div>

        </div>

    </div>

</body>

</html>
