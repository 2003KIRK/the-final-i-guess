<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

// Check if user is super admin
$check = "SELECT is_super_admin FROM advisors WHERE id = ?";
$stmt = $conn->prepare($check);
$stmt->bind_param("i", $_SESSION['user_id']);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();

if (!$user || $user['is_super_admin'] != 1) {
    echo json_encode(['success' => false, 'message' => 'Unauthorized']);
    exit;
}

// Get all advisors (including archived if requested)
$show_archived = isset($_GET['show_archived']) ? $_GET['show_archived'] : 'false';

if ($show_archived === 'true') {
    $query = "SELECT a.id, a.full_name, a.email, a.role, a.is_super_admin, a.is_archived,
                     (SELECT COUNT(*) FROM users WHERE advisor = a.full_name) as student_count
              FROM advisors a
              WHERE a.is_archived = 1
              ORDER BY a.full_name";
} else {
    $query = "SELECT a.id, a.full_name, a.email, a.role, a.is_super_admin, a.is_archived,
                     (SELECT COUNT(*) FROM users WHERE advisor = a.full_name) as student_count
              FROM advisors a
              WHERE a.is_archived = 0 OR a.is_archived IS NULL
              ORDER BY a.is_super_admin DESC, a.full_name";
}

$result = $conn->query($query);

$advisors = [];
while ($row = $result->fetch_assoc()) {
    if ($row['is_super_admin'] == 1) {
        $role_display = 'Super Admin';
    } else if ($row['role'] == 'admin') {
        $role_display = 'Admin';
    } else {
        $role_display = 'Advisor';
    }
    
    $advisors[] = [
        'id' => $row['id'],
        'full_name' => $row['full_name'],
        'email' => $row['email'],
        'role_display' => $role_display,
        'is_super_admin' => $row['is_super_admin'],
        'is_archived' => $row['is_archived'],
        'student_count' => $row['student_count']
    ];
}

echo json_encode(['success' => true, 'advisors' => $advisors]);
?>