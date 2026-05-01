<?php
require_once 'config.php';

header('Content-Type: application/json');

// Check connection
if (!$conn) {
    echo json_encode(['success' => false, 'message' => 'Database connection failed']);
    exit;
}

$query = "SELECT id, position_name FROM positions ORDER BY position_name";
$result = mysqli_query($conn, $query);

if (!$result) {
    echo json_encode(['success' => false, 'message' => 'Query failed: ' . mysqli_error($conn)]);
    exit;
}

$positions = [];
while ($row = mysqli_fetch_assoc($result)) {
    $positions[] = $row;
}

echo json_encode(['success' => true, 'data' => $positions]);
?>