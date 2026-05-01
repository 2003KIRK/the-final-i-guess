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

$data = json_decode(file_get_contents("php://input"), true);
$advisor_id = $data['id'];
$full_name = $data['full_name'];
$email = $data['email'];
$role = $data['role'];

if (!$advisor_id || !$full_name || !$email) {
    echo json_encode(['success' => false, 'message' => 'Missing required fields']);
    exit;
}

// Check if email already exists for another advisor
$email_check = "SELECT id FROM advisors WHERE email = ? AND id != ?";
$stmt = $conn->prepare($email_check);
$stmt->bind_param("si", $email, $advisor_id);
$stmt->execute();
if ($stmt->get_result()->num_rows > 0) {
    echo json_encode(['success' => false, 'message' => 'Email already exists for another advisor']);
    exit;
}

// Update advisor
if ($role == 'super_admin') {
    $update = "UPDATE advisors SET full_name = ?, email = ?, role = 'super_admin', is_super_admin = 1 WHERE id = ?";
} else if ($role == 'admin') {
    $update = "UPDATE advisors SET full_name = ?, email = ?, role = 'admin', is_super_admin = 0 WHERE id = ?";
} else {
    $update = "UPDATE advisors SET full_name = ?, email = ?, role = 'advisor', is_super_admin = 0 WHERE id = ?";
}

$stmt = $conn->prepare($update);
$stmt->bind_param("ssi", $full_name, $email, $advisor_id);

if ($stmt->execute()) {
    echo json_encode(['success' => true, 'message' => 'Advisor updated successfully']);
} else {
    echo json_encode(['success' => false, 'message' => 'Database error: ' . $conn->error]);
}
?>