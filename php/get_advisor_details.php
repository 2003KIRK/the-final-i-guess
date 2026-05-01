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

$advisor_id = isset($_GET['id']) ? intval($_GET['id']) : 0;

if (!$advisor_id) {
    echo json_encode(['success' => false, 'message' => 'Advisor ID required']);
    exit;
}

$query = "SELECT id, full_name, email, role, is_super_admin FROM advisors WHERE id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("i", $advisor_id);
$stmt->execute();
$result = $stmt->get_result();
$advisor = $result->fetch_assoc();

if (!$advisor) {
    echo json_encode(['success' => false, 'message' => 'Advisor not found']);
    exit;
}

$role_type = 'advisor';
if ($advisor['is_super_admin'] == 1) {
    $role_type = 'super_admin';
} else if ($advisor['role'] == 'admin') {
    $role_type = 'admin';
}

echo json_encode([
    'success' => true,
    'advisor' => [
        'id' => $advisor['id'],
        'full_name' => $advisor['full_name'],
        'email' => $advisor['email'],
        'role_type' => $role_type,
        'is_super_admin' => $advisor['is_super_admin']
    ]
]);
?>