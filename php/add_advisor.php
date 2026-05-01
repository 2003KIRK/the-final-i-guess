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
$full_name = $data['full_name'];
$email = $data['email'];
$role = $data['role'];

if (empty($full_name) || empty($email)) {
    echo json_encode(['success' => false, 'message' => 'Name and email are required']);
    exit;
}

// Check if email already exists
$check_email = "SELECT id FROM advisors WHERE email = ?";
$stmt = $conn->prepare($check_email);
$stmt->bind_param("s", $email);
$stmt->execute();
if ($stmt->get_result()->num_rows > 0) {
    echo json_encode(['success' => false, 'message' => 'Email already exists']);
    exit;
}

// Default password = 'password' (hash it)
$default_password = password_hash('password', PASSWORD_DEFAULT);

$query = "INSERT INTO advisors (full_name, email, password, role, is_super_admin) VALUES (?, ?, ?, ?, 0)";
$stmt = $conn->prepare($query);
$stmt->bind_param("ssss", $full_name, $email, $default_password, $role);

if ($stmt->execute()) {
    echo json_encode(['success' => true, 'message' => 'Advisor added successfully']);
} else {
    echo json_encode(['success' => false, 'message' => 'Database error: ' . $conn->error]);
}
?>