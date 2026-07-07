<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\WebinarRegistration;
use Illuminate\Support\Facades\Mail;
use App\Mail\WebinarConfirmationMail;

class WebinarPaymentController extends Controller
{
    public function pay($id)
    {
        $registration = WebinarRegistration::findOrFail($id);

        $merchant_id = config('services.ccavenue_webinar.merchant_id');
        $working_key = config('services.ccavenue_webinar.working_key');
        $access_code = config('services.ccavenue_webinar.access_code');

        $orderData = [
            'merchant_id' => $merchant_id,
            'order_id' => $registration->order_id,
            'currency' => 'INR',
            'amount' => $registration->amount,
            'redirect_url' => config('services.ccavenue_webinar.redirect_url'),
            'cancel_url' => config('services.ccavenue_webinar.cancel_url'),
            'billing_name' => $registration->name,
            'billing_tel' => $registration->phone,
            'billing_email' => $registration->email,
        ];

        $merchant_data = http_build_query($orderData);

        $encrypted_data = $this->encrypt($merchant_data, $working_key);

        return view('ccavenue.pay', compact('encrypted_data', 'access_code'));
    }

    public function response(Request $request)
    {
        $working_key = config('services.ccavenue_webinar.working_key');

        $encResponse = $request->encResp;
        $decrypted = $this->decrypt($encResponse, $working_key);

        parse_str($decrypted, $response);

        $order_id = $response['order_id'];
        $status = $response['order_status'];

        $registration = WebinarRegistration::where('order_id', $order_id)->firstOrFail();

        if ($status === "Success") {

            $registration->update([
                'payment_status' => 'paid',
                'payment_response' => json_encode($response)
            ]);

            // Send confirmation mail
            Mail::to($registration->email)
                ->send(new WebinarConfirmationMail($registration));

            return redirect()->route('webinar.success');
        }

        $registration->update([
            'payment_status' => 'failed',
            'payment_response' => json_encode($response)
        ]);

        return redirect()->route('payment.failed');
    }

    /* Same encrypt/decrypt functions from your online payment controller */

    private function encrypt($plainText, $workingKey)
{
    $secretKey = $this->hextobin(md5($workingKey));

    $initVector = pack(
        "C*",
        0x00, 0x01, 0x02, 0x03,
        0x04, 0x05, 0x06, 0x07,
        0x08, 0x09, 0x0A, 0x0B,
        0x0C, 0x0D, 0x0E, 0x0F
    );

    $encryptedText = openssl_encrypt(
        $plainText,
        'AES-128-CBC',
        $secretKey,
        OPENSSL_RAW_DATA,
        $initVector
    );

    return bin2hex($encryptedText);
}

private function decrypt($encryptedText, $workingKey)
{
    $secretKey = $this->hextobin(md5($workingKey));

    $initVector = pack(
        "C*",
        0x00, 0x01, 0x02, 0x03,
        0x04, 0x05, 0x06, 0x07,
        0x08, 0x09, 0x0A, 0x0B,
        0x0C, 0x0D, 0x0E, 0x0F
    );

    $encryptedText = $this->hextobin($encryptedText);

    return openssl_decrypt(
        $encryptedText,
        'AES-128-CBC',
        $secretKey,
        OPENSSL_RAW_DATA,
        $initVector
    );
}

private function hextobin($hexString)
{
    $length = strlen($hexString);
    $binString = "";

    for ($i = 0; $i < $length; $i += 2) {
        $binString .= chr(hexdec(substr($hexString, $i, 2)));
    }

    return $binString;
}

}

