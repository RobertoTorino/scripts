<html lang="en">
<div style="text-align: left;">
    <h3>Clean Table</h3>

</div>
<button id="myButton" class="float-center submit-button">HOME</button>

</html>

<script type="text/javascript">
    document.getElementById("thisButton").onclick = function () {
        location.href = 'index.html';
    };
</script>

<?php
$output = shell_exec('./aws-clear-table.sh');
echo "<pre>$output</pre>";

header('Location: index.html');
exit;
?>
