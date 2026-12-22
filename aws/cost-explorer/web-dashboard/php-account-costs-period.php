<html lang="en">
<div style="text-align: left;">
    <h3>Fill Table</h3>
</div>

<button id="myButton" class="float-center submit-button">HOME</button>

<?php
$filename = './index.html';

if (file_exists($filename)) {
    echo "The file $filename exists";
} else {
    echo "The file $filename does not exist";
}
?>

<script type="text/javascript">
    document.getElementById("thisButton").onclick = function () {
        location.href = 'index.html';
    };
</script>

</html>

<?php
$output = shell_exec('./aws-costs-period.sh');
echo "<pre>$output</pre>";

header('Location: index.html');
exit;
?>
