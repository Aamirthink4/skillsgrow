<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Mail\OnlinePaymentMail;
use Illuminate\Http\Request;
use App\Models\OnlinePayment;
use log;
use Illuminate\Support\Facades\Mail;
use Barryvdh\DomPDF\Facade\Pdf;


class CcavenueOnlinePaymentController extends Controller
{
    public function pay($id)
    {

        $onlinePayment = OnlinePayment::findOrFail($id);

        // $coursePrices = [
        //     'Advanced in Digital Marketing 3 Months' => 40000,
        //     'Master in Digital Marketing 6 Months' => 60000,
        //     'Weekend Classes for Digital Marketing 6 Months' => 50000,
        //     'Web Designing 6 Months' => 40000,
        //     'PHP 6 Months' => 60000,
        //     'JAVA 6 Months' => 80000,
        // ];

        // $selectedCourse = $onlinePayment->course;

        // if (!isset($coursePrices[$selectedCourse])) {
        //     abort(400, 'Invalid course selected');
        // }

        // $amount = $coursePrices[$selectedCourse];

        $merchant_id = config('services.ccavenue.merchant_id');
        $working_key = config('services.ccavenue.working_key');
        $access_code = config('services.ccavenue.access_code');
        $orderData = [
            'merchant_id' => $merchant_id,
            'order_id' => $onlinePayment->order_id,
            'currency' => 'INR',
            'amount' => $onlinePayment->amount,
            'redirect_url' => route('ccavenueOnlinePayment.response'),
            'cancel_url'   => route('ccavenueOnlinePayment.response'),
            'billing_name' => $onlinePayment->name,
            'billing_tel' => $onlinePayment->phone,
            'billing_email' => $onlinePayment->email,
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

        $onlinePayment = OnlinePayment::where('order_id', $order_id)->firstOrFail();


        if ($order_status === "Success") {
            $onlinePayment->update([
                'payment_status' => 'paid',
                'payment_response' => json_encode($response),
            ]);

            // Generate PDF
            $pdf = Pdf::loadView('pdf.receipt', [
                'payment' => $onlinePayment
            ]);

            $pdfPath = storage_path('app/receipts/receipt_' . $onlinePayment->order_id . '.pdf');

            if (!file_exists(dirname($pdfPath))) {
                mkdir(dirname($pdfPath), 0755, true);
            }

            $pdf->save($pdfPath);

            Mail::to($onlinePayment->email)->send(
                new OnlinePaymentMail(
                    $onlinePayment->name,
                    $onlinePayment->email,
                    $onlinePayment->phone,
                    $onlinePayment->course,
                    $onlinePayment->amount,
                    $onlinePayment->message,
                    $pdfPath
                )
            );



            return redirect()->route('web.enroll.success');
        } else {
            $onlinePayment->update([
                'payment_status' => 'failed',
                'payment_response' => json_encode($response),
            ]);

            return redirect()->route('payment.failed');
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
