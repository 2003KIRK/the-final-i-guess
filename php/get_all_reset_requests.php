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
    echo json_encode(['success' => false, 'message' => 'Unauthorized - Super Admin only']);
    exit;
}

// Get ALL reset requests (students AND advisors)
$query = "SELECT pr.*, 
          CASE 
              WHEN pr.user_type = 'student' THEN u.full_name
              WHEN pr.user_type = 'advisor' THEN a.full_name
          END as requester_name,
          CASE 
              WHEN pr.user_type = 'student' THEN u.email
              WHEN pr.user_type = 'advisor' THEN a.email
          END as requester_email,
          pr.user_type
          FROM password_reset_requests pr
          LEFT JOIN users u ON pr.user_id = u.id AND pr.user_type = 'student'
          LEFT JOIN advisors a ON pr.user_id = a.id AND pr.user_type = 'advisor'
          ORDER BY pr.requested_at DESC";

$result = $conn->query($query);

$requests = [];
while ($row = $result->fetch_assoc()) {
    $typeLabel = ($row['user_type'] == 'student') ? 'Student' : 'Admin/Advisor';
    $requests[] = [
        'id' => $row['id'],
        'student_name' => $row['requester_name'] . ' (' . $typeLabel . ')',
        'email' => $row['requester_email'],
        'user_type' => $row['user_type'],
        'requested_at' => $row['requested_at'],
        'status' => $row['status'],
        'reset_token' => $row['reset_token']
    ];
}

echo json_encode(['success' => true, 'requests' => $requests]);
?>