<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['logged_in' => false]);
    exit;
}

$user_id = $_SESSION['user_id'];
$user_type = $_SESSION['user_type'] ?? 'student';

// Get full user data based on type
if ($user_type == 'student') {
    $query = "SELECT u.id, u.full_name, u.email, u.school, u.position, u.advisor,
                     u.username, u.required_hours,
                     a.id as advisor_id, a.full_name as supervisor_name, a.title as supervisor_title, 
                     a.email as supervisor_email, a.department as supervisor_department
              FROM users u
              LEFT JOIN advisors a ON u.advisor = a.full_name
              WHERE u.id = ?";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $result = $stmt->get_result();
    $user_data = $result->fetch_assoc();
} else {
    $query = "SELECT id, full_name, email, role FROM advisors WHERE id = ?";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $result = $stmt->get_result();
    $user_data = $result->fetch_assoc();
}

$is_super_admin = ($_SESSION['is_super_admin'] === true || $_SESSION['is_super_admin'] == 1);
$is_advisor = ($user_type === 'admin' || $user_type === 'advisor' || $user_type === 'super_admin' || $is_super_admin);

echo json_encode([
    'logged_in' => true,
    'user_id' => $user_id,
    'full_name' => $user_data['full_name'] ?? $_SESSION['full_name'] ?? 'Unknown',
    'email' => $user_data['email'] ?? $_SESSION['email'] ?? '',
    'user_type' => $user_type,
    'school' => $user_data['school'] ?? 'Not set',
    'position' => $user_data['position'] ?? 'Not set',
    'advisor' => $user_data['advisor'] ?? 'Not assigned',
    'supervisor_name' => $user_data['supervisor_name'] ?? 'Not assigned',
    'supervisor_title' => $user_data['supervisor_title'] ?? '',
    'supervisor_email' => $user_data['supervisor_email'] ?? 'Not available',
    'supervisor_department' => $user_data['supervisor_department'] ?? 'Not available',
    'required_hours' => $user_data['required_hours'] ?? 500,
    'is_advisor' => $is_advisor,
    'is_super_admin' => $is_super_admin
]);
?>