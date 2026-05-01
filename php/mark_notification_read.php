<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$data = json_decode(file_get_contents("php://input"), true);
$notification_id = $data['notification_id'];

$query = "UPDATE notification_logs SET is_read = 1 WHERE id = ? AND recipient_id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("ii", $notification_id, $_SESSION['user_id']);
$stmt->execute();

echo json_encode(['success' => true]);
?>