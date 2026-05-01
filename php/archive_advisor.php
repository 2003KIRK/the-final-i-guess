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

if (!$advisor_id) {
    echo json_encode(['success' => false, 'message' => 'Advisor ID required']);
    exit;
}

// Check if trying to archive self
if ($advisor_id == $_SESSION['user_id']) {
    echo json_encode(['success' => false, 'message' => 'Cannot archive your own account']);
    exit;
}

// Archive the advisor (set is_archived = 1 or delete)
$archive = "UPDATE advisors SET is_archived = 1 WHERE id = ?";
$stmt = $conn->prepare($archive);
$stmt->bind_param("i", $advisor_id);

if ($stmt->execute()) {
    echo json_encode(['success' => true, 'message' => 'Advisor archived successfully']);
} else {
    echo json_encode(['success' => false, 'message' => 'Database error: ' . $conn->error]);
}
?>