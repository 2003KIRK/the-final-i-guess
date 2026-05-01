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

// Since notifications are just pending requests, we don't need to mark them as read
// They will be removed from notifications when approved/denied
echo json_encode(['success' => true, 'message' => 'Notifications updated']);
?>