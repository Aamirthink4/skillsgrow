<!DOCTYPE html>
<html>
<head>
    <title>Redirecting to Payment...</title>
</head>

<body onload="document.forms['ccavenueForm'].submit();">
    <h3>Redirecting to Payment Gateway...</h3>

    <form method="post" name="ccavenueForm" action="https://secure.ccavenue.com/transaction/transaction.do?command=initiateTransaction">
        <input type="hidden" name="encRequest" value="{{ $encrypted_data }}">
        <input type="hidden" name="access_code" value="{{ config('services.ccavenue.access_code') }}">
    </form>

</body>
</html>
