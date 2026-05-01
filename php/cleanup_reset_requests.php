<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$advisor_id = $_SESSION['user_id'];

// Verify this user is an advisor or super admin
$advisor_check = "SELECT id, is_super_admin FROM advisors WHERE id = ?";
$stmt = $conn->prepare($advisor_check);
$stmt->bind_param("i", $advisor_id);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();

if (!$user) {
    echo json_encode(['success' => false, 'message' => 'Unauthorized']);
    exit;
}

// For Super Admin, clean ALL old requests
// For regular advisor, only clean requests for their students
$is_super_admin = ($user['is_super_admin'] == 1);

// Delete requests that are:
// - approved (code generated but not used) - older than 7 days
// - used (already used)
// - denied (rejected by advisor)
// - expired (code expired)
// - status is empty or dash
$conditions = "status IN ('expired', 'used', 'denied', 'approved') 
               OR status IS NULL 
               OR status = '' 
               OR status = '-'";

if (!$is_super_admin) {
    // Get advisor name
    $advisor_name_query = "SELECT full_name FROM advisors WHERE id = ?";
    $stmt = $conn->prepare($advisor_name_query);
    $stmt->bind_param("i", $advisor_id);
    $stmt->execute();
    $advisor = $stmt->get_result()->fetch_assoc();
    $advisor_name = $advisor['full_name'];
    
    // Only delete requests from students under this advisor
    $delete_query = "DELETE pr FROM password_reset_requests pr
                     JOIN users u ON pr.user_id = u.id
                     WHERE ($conditions)
                     AND u.advisor = ?";
    $stmt = $conn->prepare($delete_query);
    $stmt->bind_param("s", $advisor_name);
} else {
    // Super Admin - delete all old requests
    $delete_query = "DELETE FROM password_reset_requests WHERE $conditions";
    $stmt = $conn->prepare($delete_query);
}

if ($stmt->execute()) {
    $deleted_count = $stmt->affected_rows;
    echo json_encode([
        'success' => true, 
        'message' => "Cleaned up $deleted_count old reset requests. Pending requests kept.",
        'deleted_count' => $deleted_count
    ]);
} else {
    echo json_encode(['success' => false, 'message' => 'Database error: ' . $conn->error]);
}
?>