<!DOCTYPE html>
<html lang='en'>
<head>
    <title>restart php</title>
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
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@100;300;400;500;700;900&display=swap"
          rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Sharp:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
          rel="stylesheet"/>

    <!--Libraries-->
    <link rel="stylesheet" href="../css/restart.css">
</head>
<body>

<div class="bumpDesignBox">
    <a class="material-symbols-sharp toolTip" onclick="window.location.assign('../../maintenance/maintenance_db.html')">
        <span> Dashboard </span>dashboard</a>
    <a class="material-symbols-sharp toolTip" onclick="window.location.assign('../../home/home.html')"> <span> Home </span>other_houses</a>
    <a class="material-symbols-sharp toolTip" id="clear_storage" onclick="location.reload()">
        <span> Clear Local Storage </span>delete_history</a>
    <a class="material-symbols-sharp toolTip" onclick="setTimeout(function() {window.close()}, 1000)"> <span> Close window </span>close</a>
    <span> <span style="position: absolute; left: 39vw; margin-top: -2vw;"> Click to Restart PHP </span></span>

    <div class="simpleButton">
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <button type="submit" class="customButton material-symbols-sharp" value="RESTART PHP" name="RESTART_PHP"
                    style="color: rgba(255, 255, 255, 0.5); position: absolute;">restart_alt
            </button>
        </form>
    </div>

</div>

<?php
putenv("TERM=xterm-256color");
error_reporting(-1);
ini_set('display_errors', 'On');

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // This block will be executed when the form is submitted
    $output = shell_exec('../logic/restart-php.sh');
    echo "<pre>$output</pre>";
}
?>
</body>
</html>
