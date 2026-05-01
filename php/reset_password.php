<?php
include 'config.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents("php://input"), true);
$reset_token = $data['reset_token'];
$new_password = $data['new_password'];

// Verify token
$token_query = "SELECT pr.*, 
                CASE 
                    WHEN pr.user_type = 'student' THEN u.email
                    WHEN pr.user_type = 'advisor' THEN a.email
                END as user_email
                FROM password_reset_requests pr
                LEFT JOIN users u ON pr.user_id = u.id AND pr.user_type = 'student'
                LEFT JOIN advisors a ON pr.user_id = a.id AND pr.user_type = 'advisor'
                WHERE pr.reset_token = ? AND pr.status = 'approved' AND pr.expires_at > NOW()";
$stmt = $conn->prepare($token_query);
$stmt->bind_param("s", $reset_token);
$stmt->execute();
$request = $stmt->get_result()->fetch_assoc();

if (!$request) {
    echo json_encode(['success' => false, 'message' => 'Invalid or expired reset token']);
    exit;
}

// Hash new password
$hashed_password = password_hash($new_password, PASSWORD_DEFAULT);

// Update password based on user type
if ($request['user_type'] == 'student') {
    $update_query = "UPDATE users SET password = ? WHERE id = ?";
} else {
    $update_query = "UPDATE advisors SET password = ? WHERE id = ?";
}

$stmt = $conn->prepare($update_query);
$stmt->bind_param("si", $hashed_password, $request['user_id']);
$stmt->execute();

// Mark token as used
$mark_used = "UPDATE password_reset_requests SET status = 'used' WHERE id = ?";
$stmt = $conn->prepare($mark_used);
$stmt->bind_param("i", $request['id']);
$stmt->execute();

echo json_encode(['success' => true, 'message' => 'Password reset successfully! You can now login.']);
?>