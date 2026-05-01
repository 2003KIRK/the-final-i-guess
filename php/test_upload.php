<?php
$upload_dir = '../uploads/requirements/';
echo "Upload directory: " . $upload_dir . "<br>";
echo "Directory exists: " . (file_exists($upload_dir) ? 'Yes' : 'No') . "<br>";
echo "Directory writable: " . (is_writable($upload_dir) ? 'Yes' : 'No') . "<br>";

if (!file_exists($upload_dir)) {
    mkdir($upload_dir, 0777, true);
    echo "Directory created!<br>";
}
?>