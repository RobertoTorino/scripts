<!DOCTYPE html>
<html class="notranslate" lang="en" translate="no">
<meta content="notranslate" name="robots">
<head>
    <title>PHP INFO</title>
    <!--Favicons-->
    <script src="../../shared/js/others/favicons.js"></script>
    <script>addFaviconLinks('../../shared/favicon-package');</script>
    <!--Metadata -->
    <script src="../../shared/js/others/metadata.js"></script>
    <script>addMetaTags();</script>
    <!--Google fonts-->
    <link href="https://fonts.googleapis.com" rel="preconnect">
    <link crossorigin href="https://fonts.gstatic.com" rel="preconnect">
    <link href="https://fonts.googleapis.com/css2?family=Raleway:wght@100;200;300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@100;200;300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Sharp:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
          rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
          rel="stylesheet"/>
</head>
<body style="background-color: #3f4973">


<?php
putenv("TERM=xterm-256color");
error_reporting(-1);
ini_set('display_errors', 'On');
error_log("custom log message", 3, "php_errors.log");

phpinfo();
$name = ob_get_contents();
//ob_end_clean();
?>

</body>
</html>
