<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$advisor_id = $_SESSION['user_id'];

// Get advisor name
$advisor_query = "SELECT full_name FROM advisors WHERE id = ?";
$stmt = $conn->prepare($advisor_query);
$stmt->bind_param("i", $advisor_id);
$stmt->execute();
$advisor_result = $stmt->get_result();
$advisor = $advisor_result->fetch_assoc();

if (!$advisor) {
    echo json_encode(['success' => false, 'message' => 'Advisor not found']);
    exit;
}

$advisor_name = $advisor['full_name'];

// Get reset requests for students under this advisor
$query = "SELECT pr.*, u.full_name as student_name, u.email 
          FROM password_reset_requests pr
          JOIN users u ON pr.user_id = u.id
          WHERE u.advisor = ? AND pr.user_type = 'student'
          ORDER BY pr.requested_at DESC";

$stmt = $conn->prepare($query);
$stmt->bind_param("s", $advisor_name);
$stmt->execute();
$result = $stmt->get_result();

$requests = [];
while ($row = $result->fetch_assoc()) {
    $requests[] = [
        'id' => $row['id'],
        'student_name' => $row['student_name'],
        'email' => $row['email'],
        'requested_at' => $row['requested_at'],
        'status' => $row['status'],
        'reset_token' => $row['reset_token']
    ];
}

echo json_encode(['success' => true, 'requests' => $requests]);
?>