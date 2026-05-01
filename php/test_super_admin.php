<?php
session_start();
header('Content-Type: application/json');
echo json_encode([
    'session' => $_SESSION,
    'is_super_admin' => $_SESSION['is_super_admin'] ?? false,
    'user_type' => $_SESSION['user_type'] ?? 'none'
]);
?>