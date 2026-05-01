<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$user_id = $_SESSION['user_id'];
$data = json_decode(file_get_contents("php://input"), true);

$full_name = $data['full_name'];
$email = $data['email'];
$school = $data['school'];
$position = $data['position'];
$advisor = $data['advisor'];

if (empty($full_name) || empty($email)) {
    echo json_encode(['success' => false, 'message' => 'Name and email are required']);
    exit;
}

// Update user profile
$query = "UPDATE users SET full_name = ?, email = ?, school = ?, position = ?, advisor = ? WHERE id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("sssssi", $full_name, $email, $school, $position, $advisor, $user_id);

if ($stmt->execute()) {
    // Update session
    $_SESSION['full_name'] = $full_name;
    $_SESSION['email'] = $email;
    
    echo json_encode(['success' => true, 'message' => 'Profile updated successfully']);
} else {
    echo json_encode(['success' => false, 'message' => 'Database error: ' . $conn->error]);
}
?>