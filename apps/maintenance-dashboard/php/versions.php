<!DOCTYPE html>
<html class="notranslate" lang="en" translate="no">
<meta content="notranslate" name="robots">
<head>
    <title>LOGIC</title>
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
    <!--stylesheets-->
    <link rel="stylesheet" href="../../shared/css/main/main-logic.css">
</head>
<body>

<div style="text-align: center">

    <hr class="hrLogic">

    <!-- Scroll to Top button-->
    <button class="material-symbols-sharp scrollLogic" onclick="scrollToTop()">expand_less</button>

    <a class="material-symbols-sharp toolTip"
       onclick="window.location.assign('../../compliance/dashboard.html')">
        <span> </span>dashboard</a>
    <a class="material-symbols-sharp toolTip" onclick="window.location.assign('../../home/home.html')"> <span> </span>other_houses</a>
    <a class="material-symbols-sharp toolTip" onclick="location.reload()"><span> </span>autorenew</a>
    <a class="material-symbols-sharp toolTip" id="clear_storage" onclick="location.reload()"
       style="white-space: nowrap"> <span> </span>delete_history</a>

    <!-- Scroll to Bottom button -->
    <button class="material-symbols-sharp scrollLogic" onclick="scrollToBottom()">
        expand_more
    </button>
    <!-- Back to Top button -->
    <button class="material-symbols-sharp" id="backToTopBtn" onclick="scrollToTop()"> expand_less</button>
    <hr class="hrLogicBottom">
</div>

<?php
putenv("TERM=xterm-256color");
error_reporting(-1);
ini_set('display_errors', 'On');


$directory = '../../'; // Adjust this to your main directory
$iterator = new RecursiveIteratorIterator(new RecursiveDirectoryIterator($directory));

// List of files and directories to exclude
$excludedFiles = ['.gitignore', 'robots.txt', 'php.ini', 'jquery-3.7.1.min.js'];
$excludedDirectories = ['shared'];

// Array to store file details
$fileDetails = [];

foreach ($iterator as $file) {
    $fullPath = $file->getPathname();

    // Exclude specified directories and files
    if (shouldExcludeItem($fullPath, $excludedDirectories, $excludedFiles)) {
        continue;
    }

    // Process all files
    $lastModifiedTime = filemtime($fullPath);
    $readableTime = date('d-m-Y H:i:s', $lastModifiedTime);
    $size = is_file($fullPath) ? filesize($fullPath) : 0; // Check if it's a file before getting size

    // Store file details in the array
    $fileDetails[] = [
        'path' => $fullPath,
        'lastModified' => $lastModifiedTime,
        'readableTime' => $readableTime,
        'size' => $size
    ];
}

/**
 * Check if the current directory or file should be excluded based on the exclusion list.
 *
 * @param string $fullPath The full path of the directory or file.
 * @param array $excludedDirectories The list of directories to be excluded.
 * @param array $excludedFiles The list of files to be excluded.
 * @return bool Whether the directory or file should be excluded.
 */
function shouldExcludeItem(string $fullPath, array $excludedDirectories, array $excludedFiles): bool
{
    $baseName = basename($fullPath);
    $directoryName = dirname($fullPath);

    // Check if the directory or file should be excluded
    foreach ($excludedDirectories as $excludedDir) {
        if (strpos($directoryName, $excludedDir) !== false) {
            return true;
        }
    }

    if (is_file($fullPath) && in_array($baseName, $excludedFiles)) {
        return true;
    }

    return false;
}

// Filter parameters
$filenameFilter = $_GET['filename'] ?? '';
$extensionFilter = $_GET['extension'] ?? '';

// Sorting options
$sortBy = $_GET['sort'] ?? 'date'; // Default to sorting by date
$sortOrder = $_GET['order'] ?? 'desc'; // Default to descending order

// Sort the file details array based on the chosen sorting options
usort($fileDetails, function ($a, $b) use ($sortBy, $sortOrder) {
    switch ($sortBy) {
        case 'name':
            return $sortOrder === 'asc' ? strcmp($a['path'], $b['path']) : strcmp($b['path'], $a['path']);
        case 'size':
            return $sortOrder === 'asc' ? $a['size'] - $b['size'] : $b['size'] - $a['size'];
        case 'date':
            return $sortOrder === 'asc' ? $a['lastModified'] - $b['lastModified'] : $b['lastModified'] - $a['lastModified'];
        default: // 'date' (default)
            return $sortOrder === 'asc' ? $a['lastModified'] - $b['lastModified'] : $b['lastModified'] - $a['lastModified'];
    }
});

// Output the total number of files found at the top of the page
echo '<div class="phpContainer">';
echo '<div class="numberOfFilesFound"> Number of files found: ' . count($fileDetails) . '</div>';
echo '</div>';

echo '<hr class="hrFilesFoundBottom">';
// Output the filter form
echo '<form method="get" action="#">';
echo '<div class="logicContainer">';
echo '<input class="filterByFilename" type="text" id="filename" placeholder="Filter by filename" name="filename" value="' . htmlspecialchars($filenameFilter) . '">';
echo '<input class="filterByExtension" type="text" id="extension" placeholder="Filter by extension" name="extension" value="' . htmlspecialchars($extensionFilter) . '">';


echo '<select class="sortNameSizeDate" id="sort" name="sort">';
echo '<option value="name" ' . ($sortBy === 'name' ? 'selected' : '') . '>Sort name</option>';
echo '<option value="size" ' . ($sortBy === 'size' ? 'selected' : '') . '>Sort size</option>';
echo '<option value="date" ' . ($sortBy === 'date' ? 'selected' : '') . '>Sort date</option>';
echo '</select>';

echo '<select class="sortOrder" id="order" name="order">';
echo '<option value="asc" ' . ($sortOrder === 'asc' ? 'selected' : '') . '>Sort ascending</option>';
echo '<option value="desc" ' . ($sortOrder === 'desc' ? 'selected' : '') . '>Sort descending</option>';
echo '</select>';

echo '<button class="filterButton" type="submit" >Apply Filters</button>';
echo '<button class="clearButton" type="button" onclick="clearFilter()">Clear Filters</button>';


echo '<hr class="hrAfterButtons">';

echo '<br>';
echo '<br>';

echo '</div>';
echo '</div>';
echo '<div>';
echo '</div>';
echo '</form>';
echo '</div>';

echo '<hr class="hrBottom">';
echo '</div>';

// Output the sorted and filtered file details with clickable links.
foreach ($fileDetails as $details) {
    // Remove the parent directory part from the path.
    $shortPath = str_replace($directory, '', $details['path']);

    // Apply filters.
    if ((empty($filenameFilter) || fnmatch($filenameFilter, $shortPath)) &&
        (empty($extensionFilter) || pathinfo($shortPath, PATHINFO_EXTENSION) == $extensionFilter)) {
        echo '<pre><a href="' . $details['path'] . '" target="_blank">' . $shortPath . '&nbsp; </a> ' . $details['lastModified'] . ' | updated: ' . $details['readableTime'] . ' | size: ' . formatBytes($details['size']) . '</pre>';
    }
}
/**
 * Format bytes into a human-readable format.
 *
 * @param int $bytes The number of bytes.
 * @param int $decimals The number of decimal places.
 * @return string Formatted size.
 */
function formatBytes(int $bytes, int $decimals = 2): string
{
    $size = [' B', ' KB', ' MB', ' GB', ' TB', ' PB', ' EB', ' ZB', ' YB'];
    $factor = floor((strlen($bytes) - 1) / 3);
    return sprintf("%.{$decimals}f", $bytes / (1024 ** $factor)) . @$size[$factor];
}

?>

<script>
    function clearFilter() {
        document.getElementById('filename').value = '';
        document.getElementById('extension').value = '';
        document.getElementById('sort').value = 'date';
        document.getElementById('order').value = 'desc';
        document.forms[0].submit();
    }
</script>

<script>
    function scrollToTop() {
        document.body.scrollTop = 0; // For Safari
        document.documentElement.scrollTop = 0; // For Chrome, Firefox, IE, and Opera
    }

    function scrollToBottom() {
        document.body.scrollTop = document.body.scrollHeight; // For Safari
        document.documentElement.scrollTop = document.documentElement.scrollHeight; // For Chrome, Firefox, IE, and Opera
    }
</script>

<script>
    // Function to toggle the visibility of the back-to-top button
    function toggleBackToTopButton() {
        let backToTopBtn = document.getElementById("backToTopBtn");
        if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
            backToTopBtn.style.display = "block";
        } else {
            backToTopBtn.style.display = "none";
        }
    }

    // Attach the toggleBackToTopButton function to the scroll event
    window.onscroll = function () {
        toggleBackToTopButton();
    };
</script>

<h1 style="visibility: hidden">extra whitespace at bottom</h1>
</body>
</html>
