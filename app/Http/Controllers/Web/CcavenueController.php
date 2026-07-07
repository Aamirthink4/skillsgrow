<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\EnrollNow;
use log;
use App\Mail\ThankyouMail;
use Illuminate\Support\Facades\Mail;
use Barryvdh\DomPDF\Facade\Pdf;



class CcavenueController extends Controller
{
    public function pay($id)
    {

        $enroll = EnrollNow::findOrFail($id);

        $coursePrices = [
            'Basic in Digital Marketing 3 Months' => 500,
            'Master in Digital Marketing 6 Months' => 500,
            'Weekend Classes for Digital Marketing 6 Months' => 500,
            'Web Designing 6 Months' => 500,
            'PHP 6 Months' => 500,
            'JAVA 6 Months' => 500,
        ];

        $selectedCourse = $enroll->course;

        if (!isset($coursePrices[$selectedCourse])) {
            abort(400, 'Invalid course selected');
        }

        $amount = $coursePrices[$selectedCourse];

        $enroll->update([
            'amount' => $amount,           // final amount in rupees
        ]);

        $merchant_id = config('services.ccavenue.merchant_id');
        $working_key = config('services.ccavenue.working_key');
        $access_code = config('services.ccavenue.access_code');
        $orderData = [
            'merchant_id' => $merchant_id,
            'order_id' => $enroll->order_id,
            'currency' => 'INR',
            'amount' => $amount,
            // 'amount' => '1',
            'redirect_url' => config('services.ccavenue.redirect_url'),
            'cancel_url' => config('services.ccavenue.cancel_url'),
            'billing_name' => $enroll->candidate_name,
            'billing_tel' => $enroll->phone,
            'billing_email' => $enroll->email,
        ];

        $merchant_data = '';
        foreach ($orderData as $key => $value) {
            $merchant_data .= $key . '=' . $value . '&';
        }
        $merchant_data = rtrim($merchant_data, '&');

        $encrypted_data = $this->encrypt($merchant_data, $working_key);

        return view('ccavenue.pay', compact('encrypted_data', 'access_code'));
    }

    public function response(Request $request)
    {
        \Log::info('CCAvenue Response', $request->all());

        $working_key = config('services.ccavenue.working_key');

        $encResponse = $request->input('encResp');

        $decrypted = $this->decrypt($encResponse, $working_key);

        parse_str($decrypted, $response);

        $order_id = $response['order_id'];
        $order_status = $response['order_status'];

        $enroll = EnrollNow::where('order_id', $order_id)->first();

        if ($order_status === "Success") {

            // Generate Registration No (only if not already generated)
            if (!$enroll->registration_no) {

                $datePart = now()->format('dmY'); // 23012026

                // Count registrations for today
                $todayCount = EnrollNow::whereDate('created_at', now()->toDateString())
                    ->whereNotNull('registration_no')
                    ->count() + 1;

                $sequence = str_pad($todayCount, 5, '0', STR_PAD_LEFT);

                $registrationNo = 'SG' . $datePart . $sequence;

                $enroll->registration_no = $registrationNo;
            }

            $enroll->update([
                'payment_status' => 'paid',
                'payment_response' => json_encode($response),
            ]);

            // Generate PDF
            $pdf = Pdf::loadView('payment.receipt', [
                'enroll' => $enroll,
                'batch'  => $enroll->batch
            ]);

            $pdfPath = storage_path('app/receipts/receipt_' . $enroll->order_id . '.pdf');

            if (!file_exists(dirname($pdfPath))) {
                mkdir(dirname($pdfPath), 0755, true);
            }

            $pdf->save($pdfPath);

            $recipients = [
                $enroll->email,
                'Enquiry@skillsgrow.co.in',
            ];

            Mail::to($recipients)->send(new ThankyouMail($enroll, $pdfPath));


            // Mail::to($enroll->email)->send(new ThankyouMail($enroll, $pdfPath));


            return redirect()->route('web.enroll.success');
        } else {
            $enroll->update([
                'payment_status' => 'failed',
                'payment_response' => json_encode($response),
            ]);

            return redirect()->route('web.enroll.failed');
        }
    }

    private function encrypt($plainText, $workingKey)
    {
        $secretKey = $this->hextobin(md5($workingKey));
        $initVector = pack(
            "C*",
            0x00,
            0x01,
            0x02,
            0x03,
            0x04,
            0x05,
            0x06,
            0x07,
            0x08,
            0x09,
            0x0A,
            0x0B,
            0x0C,
            0x0D,
            0x0E,
            0x0F
        );

        $encryptedText = openssl_encrypt($plainText, 'AES-128-CBC', $secretKey, OPENSSL_RAW_DATA, $initVector);
        return bin2hex($encryptedText);
    }

    private function decrypt($encryptedText, $workingKey)
    {
        $secretKey = $this->hextobin(md5($workingKey));

        $initVector = pack(
            "C*",
            0x00,
            0x01,
            0x02,
            0x03,
            0x04,
            0x05,
            0x06,
            0x07,
            0x08,
            0x09,
            0x0A,
            0x0B,
            0x0C,
            0x0D,
            0x0E,
            0x0F
        );

        $encryptedText = $this->hextobin($encryptedText);
        return openssl_decrypt($encryptedText, 'AES-128-CBC', $secretKey, OPENSSL_RAW_DATA, $initVector);
    }

    private function hextobin($hexString)
    {
        $length = strlen($hexString);
        $binString = '';
        for ($i = 0; $i < $length; $i += 2) {
            $binString .= chr(hexdec(substr($hexString, $i, 2)));
        }
        return $binString;
    }
}
