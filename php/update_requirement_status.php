<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$advisor_id = $_SESSION['user_id'];
$data = json_decode(file_get_contents("php://input"), true);

$student_id = $data['student_id'];
$requirement_type = $data['requirement_type'];
$status = $data['status'];
$comments = $data['comments'] ?? '';

// Map frontend type to database type
$type_map = [
    'endorsement' => 'endorsement',
    'moa' => 'moa',
    'intent' => 'intent'
];
$db_type = $type_map[$requirement_type];

// Verify advisor
$advisor_query = "SELECT full_name FROM advisors WHERE id = ?";
$stmt = $conn->prepare($advisor_query);
$stmt->bind_param("i", $advisor_id);
$stmt->execute();
$advisor = $stmt->get_result()->fetch_assoc();

if (!$advisor) {
    echo json_encode(['success' => false, 'message' => 'Advisor not found']);
    exit;
}

// Verify student belongs to this advisor
$verify_query = "SELECT id, full_name FROM users WHERE id = ? AND advisor = ?";
$stmt = $conn->prepare($verify_query);
$stmt->bind_param("is", $student_id, $advisor['full_name']);
$stmt->execute();
$student = $stmt->get_result()->fetch_assoc();

if (!$student) {
    echo json_encode(['success' => false, 'message' => 'Unauthorized']);
    exit;
}

if ($status === 'rejected') {
    // Get the file path before deleting
    $get_file = "SELECT file_path FROM requirements WHERE user_id = ? AND requirement_type = ?";
    $stmt = $conn->prepare($get_file);
    $stmt->bind_param("is", $student_id, $db_type);
    $stmt->execute();
    $result = $stmt->get_result();
    $file_data = $result->fetch_assoc();
    
    if ($file_data && $file_data['file_path']) {
        // Delete the physical file from server
        $full_path = __DIR__ . '/../' . $file_data['file_path'];
        if (file_exists($full_path)) {
            unlink($full_path);
        }
    }
    
    // Delete the record from database
    $delete_query = "DELETE FROM requirements WHERE user_id = ? AND requirement_type = ?";
    $stmt = $conn->prepare($delete_query);
    $stmt->bind_param("is", $student_id, $db_type);
    
    if ($stmt->execute()) {
        // Create notification for student
        $notif_message = "Your " . ucfirst($requirement_type) . " was rejected. Reason: " . $comments . ". Please upload a new file.";
        $notif_query = "INSERT INTO notification_logs (recipient_id, recipient_type, type, message) 
                        VALUES (?, 'student', 'requirement', ?)";
        $stmt = $conn->prepare($notif_query);
        $stmt->bind_param("is", $student_id, $notif_message);
        $stmt->execute();
        
        echo json_encode(['success' => true, 'message' => 'Requirement rejected and removed. Student notified.']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Database error']);
    }
} elseif ($status === 'approved') {
    // Update status to approved (keep the file)
    $update_query = "UPDATE requirements SET status = 'approved', reviewed_at = NOW(), reviewed_by = ?, comments = ? 
                     WHERE user_id = ? AND requirement_type = ?";
    $stmt = $conn->prepare($update_query);
    $stmt->bind_param("isis", $advisor_id, $comments, $student_id, $db_type);
    
    if ($stmt->execute()) {
        // Create notification for student
        $notif_message = "Your " . ucfirst($requirement_type) . " has been approved!";
        $notif_query = "INSERT INTO notification_logs (recipient_id, recipient_type, type, message) 
                        VALUES (?, 'student', 'requirement', ?)";
        $stmt = $conn->prepare($notif_query);
        $stmt->bind_param("is", $student_id, $notif_message);
        $stmt->execute();
        
        echo json_encode(['success' => true, 'message' => 'Requirement approved']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Database error']);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Invalid status']);
}
?>