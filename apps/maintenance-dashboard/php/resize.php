<!DOCTYPE html>
<html lang='en'>
<head>
    <title>RESIZE IMAGE</title>
    <meta charSet='UTF-8'>
    <meta http-equiv='x-ua-compatible' content='IE=edge'>
    <meta http-equiv='content-Type' content='text/html; charset=iso-8859-1'>
    <meta name='viewport' content='width=device-width, initial-scale=1'>
    <meta name='mobile-web-app-capable' content='yes'>
    <meta name='apple-mobile-web-app-capable' content='yes'>
    <meta name='apple-mobile-web-app-status-bar-style' content='black'>

    <!--Favicons-->
    <link href="../../shared/favicon-package/apple-touch-icon.png" rel="apple-touch-icon" sizes="180x180">
    <link href="../../shared/favicon-package/favicon-32x32.png" rel="icon" sizes="32x32" type="image/png">
    <link href="../../shared/favicon-package/android-chrome-192x192.png" rel="icon" sizes="192x192"
          type="image/png">
    <link href="../../shared/favicon-package/favicon-16x16.png" rel="icon" sizes="16x16" type="image/png">

    <link color="#5BBAD5" href="../../shared/favicon-package/safari-pinned-tab.svg" rel="mask-icon">
    <meta content="#2B5797" name="msapplication-TileColor">
    <meta content="#FFFFFF" name="theme-color">

    <!--Google fonts-->
    <link href="https://fonts.googleapis.com" rel="preconnect">
    <link rel='preconnect' href='https://fonts.gstatic.com' crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@100;200;300;400;500;600;700;800;900&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Sharp:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" rel="stylesheet"/>

    <!--Libraries-->
    <link rel="stylesheet" href="../css/resize.css">
</head>
<body>

<div class="bumpDesignBox" style="height: 4vw; width: 100%; position: inherit; margin-bottom: 1vw;">
    <a class="material-symbols-sharp toolTip" onclick="window.location.assign('../../maintenance/maintenance_db.html')" style="white-space: nowrap"> <span> Dashboard </span>dashboard</a>
    <a class="material-symbols-sharp toolTip" style="white-space: nowrap; margin-top: .7vw; font-size: 2.7vw;" onclick="window.location.assign('../../home/home.html')"> <span> Home </span>other_houses</a>
    <a class="material-symbols-sharp toolTip" onclick="location.reload()" style="white-space: nowrap"> <span> Renew </span>autorenew</a>
    <a class="material-symbols-sharp toolTip" id="clear_storage" onclick="location.reload()" style="white-space: nowrap"> <span> Clear Local Storage </span>delete_history</a>

    <form method="post" id="yourFormId" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <!-- Replace the default submit button with Material Design icon -->
        <span style="line-height: 2.3vw;">Resize image => &nbsp;</span>
        <button type="submit" form="yourFormId" value="Submit" style="display: none;"></button>
        <a class="material-symbols-sharp" onclick="document.getElementById('yourFormId').submit()"><span> </span>image</a>
    </form>
</div>

<!--An HTML form with a submit button.-->
<!--The form has its method set to "post" to ensure that the PHP code is executed when the form is submitted.-->
<!--The action of the form is set to htmlspecialchars($_SERVER["PHP_SELF"]), which ensures that the form submits to the same PHP script.-->
<!--The PHP code inside the script checks if the form has been submitted ($_SERVER["REQUEST_METHOD"] == "POST") and then executes the shell command if it has.-->
<!--When the user clicks the "Restart PHP" button, the form is submitted, and the PHP code will be executed, restarting PHP and displaying the output.-->

<?php
putenv("TERM=xterm-256color");
error_reporting(-1);
ini_set('display_errors', 'On');

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // This block will be executed when the form is submitted
    $output = shell_exec('../logic/resize_images_im.sh');
    echo "<pre>$output</pre>";
}
?>

<script src="js/clear-local-storage.js" type="text/javascript"></script>
</body>
</html>
