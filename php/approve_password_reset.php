<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$approver_id = $_SESSION['user_id'];
$is_super_admin = ($_SESSION['is_super_admin'] == 1);
$data = json_decode(file_get_contents("php://input"), true);

// Debug log
error_log("=== approve_password_reset.php called ===");
error_log("Request data: " . print_r($data, true));

$request_id = isset($data['request_id']) ? intval($data['request_id']) : 0;
$action = isset($data['action']) ? $data['action'] : '';

if (!$request_id) {
    echo json_encode(['success' => false, 'message' => 'Request ID required']);
    exit;
}

// Get request details
$query = "SELECT pr.*, 
          CASE 
              WHEN pr.user_type = 'student' THEN u.advisor
              WHEN pr.user_type = 'advisor' THEN NULL
          END as advisor_name
          FROM password_reset_requests pr
          LEFT JOIN users u ON pr.user_id = u.id AND pr.user_type = 'student'
          WHERE pr.id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("i", $request_id);
$stmt->execute();
$request = $stmt->get_result()->fetch_assoc();

error_log("Found request: " . print_r($request, true));

if (!$request) {
    echo json_encode(['success' => false, 'message' => 'Request not found']);
    exit;
}

// Check authorization
$is_authorized = false;

if ($request['user_type'] == 'student') {
    // Student request - advisor or super admin can approve
    if ($is_super_admin) {
        $is_authorized = true;
    } else {
        // Check if current user is the student's advisor
        $advisor_check = "SELECT id FROM advisors WHERE full_name = ? AND id = ?";
        $stmt = $conn->prepare($advisor_check);
        $stmt->bind_param("si", $request['advisor_name'], $approver_id);
        $stmt->execute();
        $is_authorized = $stmt->get_result()->num_rows > 0;
    }
} else {
    // Admin/Advisor request - only super admin can approve
    $is_authorized = $is_super_admin;
}

if (!$is_authorized) {
    echo json_encode(['success' => false, 'message' => 'You are not authorized to approve this request']);
    exit;
}

if ($action === 'generate') {
    // Check if already approved
    if ($request['status'] === 'approved') {
        // Return existing code instead of generating new one
        echo json_encode([
            'success' => true,
            'action' => 'generate',
            'message' => 'Code already generated',
            'reset_code' => $request['reset_token'],
            'student_name' => $request['user_type'] == 'student' ? 'Student' : 'Admin',
            'student_email' => 'Check email'
        ]);
        exit;
    }
    
    // Generate a 6-digit code
    $reset_code = sprintf("%06d", mt_rand(1, 999999));
    $expires_at = date('Y-m-d H:i:s', strtotime('+24 hours'));
    
    $update_query = "UPDATE password_reset_requests 
                     SET reset_token = ?, status = 'approved', expires_at = ?, approved_at = NOW(), approved_by = ? 
                     WHERE id = ?";
    $stmt = $conn->prepare($update_query);
    $stmt->bind_param("ssii", $reset_code, $expires_at, $approver_id, $request_id);
    
    if ($stmt->execute()) {
        // Get requester info
        if ($request['user_type'] == 'student') {
            $name_query = "SELECT full_name, email FROM users WHERE id = ?";
        } else {
            $name_query = "SELECT full_name, email FROM advisors WHERE id = ?";
        }
        $stmt = $conn->prepare($name_query);
        $stmt->bind_param("i", $request['user_id']);
        $stmt->execute();
        $user_info = $stmt->get_result()->fetch_assoc();
        
        echo json_encode([
            'success' => true, 
            'action' => 'generate',
            'message' => 'Reset code generated!',
            'reset_code' => $reset_code,
            'student_name' => $user_info['full_name'] ?? 'User',
            'student_email' => $user_info['email'] ?? 'Email not found'
        ]);
    } else {
        echo json_encode(['success' => false, 'message' => 'Database error: ' . $conn->error]);
    }
} else if ($action === 'deny') {
    $update_query = "UPDATE password_reset_requests SET status = 'denied', approved_at = NOW(), approved_by = ? WHERE id = ?";
    $stmt = $conn->prepare($update_query);
    $stmt->bind_param("ii", $approver_id, $request_id);
    
    if ($stmt->execute()) {
        echo json_encode(['success' => true, 'action' => 'deny', 'message' => 'Reset request denied']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Database error: ' . $conn->error]);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Invalid action']);
}
?>