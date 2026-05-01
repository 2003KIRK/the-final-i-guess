<?php
include 'config.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents("php://input"), true);
$email = $data['email'];

if (empty($email)) {
    echo json_encode(['success' => false, 'message' => 'Email is required']);
    exit;
}

// ==================== CHECK STUDENTS FIRST ====================
$student_query = "SELECT u.id, u.full_name, u.advisor, 'student' as user_type 
                  FROM users u 
                  WHERE u.email = ?";
$stmt = $conn->prepare($student_query);
$stmt->bind_param("s", $email);
$stmt->execute();
$student_result = $stmt->get_result();
$user = $student_result->fetch_assoc();

if ($user) {
    // Student found - notify their advisor
    $notify_user_type = 'advisor';
    $notify_message = "Student " . $user['full_name'] . " requested a password reset";
    
    // Get advisor ID from advisor name
    $advisor_query = "SELECT id FROM advisors WHERE full_name = ?";
    $stmt = $conn->prepare($advisor_query);
    $stmt->bind_param("s", $user['advisor']);
    $stmt->execute();
    $advisor_result = $stmt->get_result();
    $advisor = $advisor_result->fetch_assoc();
    
    if ($advisor) {
        $notify_user_id = $advisor['id'];
    } else {
        // If advisor not found, send to super admin
        $super_query = "SELECT id FROM advisors WHERE is_super_admin = 1 LIMIT 1";
        $super_result = $conn->query($super_query);
        $super_admin = $super_result->fetch_assoc();
        $notify_user_id = $super_admin['id'];
        $notify_user_type = 'super_admin';
        $notify_message = "Student " . $user['full_name'] . " requested a password reset (Advisor not found)";
    }
} 
// ==================== CHECK ADMINS/ADVISORS ====================
else {
    $admin_query = "SELECT a.id, a.full_name, a.role, 'advisor' as user_type 
                    FROM advisors a 
                    WHERE a.email = ?";
    $stmt = $conn->prepare($admin_query);
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $admin_result = $stmt->get_result();
    $user = $admin_result->fetch_assoc();
    
    if (!$user) {
        echo json_encode(['success' => false, 'message' => 'Email not found in our records']);
        exit;
    }
    
    // Admin/Advisor found - notify SUPER ADMIN only
    $notify_user_type = 'super_admin';
    $notify_message = $user['full_name'] . " (" . $user['role'] . ") requested a password reset";
    
    // Get super admin ID
    $super_query = "SELECT id FROM advisors WHERE is_super_admin = 1 LIMIT 1";
    $super_result = $conn->query($super_query);
    $super_admin = $super_result->fetch_assoc();
    
    if (!$super_admin) {
        echo json_encode(['success' => false, 'message' => 'No super admin found to process request']);
        exit;
    }
    
    $notify_user_id = $super_admin['id'];
}

// Generate unique reset key
$reset_key = bin2hex(random_bytes(32));
$expires_at = date('Y-m-d H:i:s', strtotime('+24 hours'));

// Save reset request
$insert_query = "INSERT INTO password_reset_requests (user_id, user_type, reset_key, expires_at, status) 
                 VALUES (?, ?, ?, ?, 'pending')";
$stmt = $conn->prepare($insert_query);
$stmt->bind_param("isss", $user['id'], $user['user_type'], $reset_key, $expires_at);
$stmt->execute();
$request_id = $conn->insert_id;

// Create notification for the approver
$notif_query = "INSERT INTO notification_logs (recipient_id, recipient_type, type, message, request_id) 
                VALUES (?, ?, 'password_reset', ?, ?)";
$stmt = $conn->prepare($notif_query);
$stmt->bind_param("issi", $notify_user_id, $notify_user_type, $notify_message, $request_id);
$stmt->execute();

$response_message = ($user['user_type'] == 'student') 
    ? 'Reset request submitted. Your advisor will review your request.'
    : 'Reset request submitted. Super Admin will review your request.';

echo json_encode([
    'success' => true, 
    'message' => $response_message,
    'request_id' => $request_id,
    'user_type' => $user['user_type']
]);
?>