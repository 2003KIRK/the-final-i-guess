<?php
session_start();
header('Content-Type: text/html');
echo "<pre>";
print_r($_SESSION);
echo "</pre>";
echo "Session ID: " . session_id();
?>