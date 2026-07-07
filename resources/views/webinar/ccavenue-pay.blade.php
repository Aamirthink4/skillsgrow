<form method="post" action="{{ $actionUrl }}">
    <input type="hidden" name="encRequest" value="{{ $encRequest }}">
    <input type="hidden" name="access_code" value="{{ $access_code }}">
</form>

<script>
document.forms[0].submit();
</script>
