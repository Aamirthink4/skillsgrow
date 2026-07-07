<?php

namespace App\Helpers;

class CcAvenueHelper
{
    public static function encrypt($plainText, $key)
    {
        $key = pack('H*', md5($key));
        $iv = pack('C*', ...range(0, 15));
        return base64_encode(openssl_encrypt($plainText, 'AES-128-CBC', $key, OPENSSL_RAW_DATA, $iv));
    }

    public static function decrypt($encryptedText, $key)
    {
        $key = pack('H*', md5($key));
        $iv = pack('C*', ...range(0, 15));
        return openssl_decrypt(base64_decode($encryptedText), 'AES-128-CBC', $key, OPENSSL_RAW_DATA, $iv);
    }
}
