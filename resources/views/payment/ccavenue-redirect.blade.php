<form method="post" action="{{ config('ccavenue.url') }}">
    <input type="hidden" name="encRequest" value="{{ $encryptedData }}">
    <input type="hidden" name="access_code" value="{{ config('ccavenue.access_code') }}">
</form>

<script>
    document.forms[0].submit();
</script>
