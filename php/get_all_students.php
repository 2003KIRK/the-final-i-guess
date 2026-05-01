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

// Filter by advisor if provided
$advisor_filter = isset($_GET['advisor']) ? $_GET['advisor'] : '';

if ($advisor_filter) {
    $query = "SELECT u.id, u.full_name, u.advisor, u.school, u.position, u.required_hours,
                     COALESCE(SUM(al.total_hours_rendered), 0) as completed_hours
              FROM users u
              LEFT JOIN attendance_logs al ON u.id = al.user_id
              WHERE u.advisor = ?
              GROUP BY u.id
              ORDER BY u.full_name";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("s", $advisor_filter);
    $stmt->execute();
    $result = $stmt->get_result();
} else {
    $query = "SELECT u.id, u.full_name, u.advisor, u.school, u.position, u.required_hours,
                     COALESCE(SUM(al.total_hours_rendered), 0) as completed_hours
              FROM users u
              LEFT JOIN attendance_logs al ON u.id = al.user_id
              GROUP BY u.id
              ORDER BY u.full_name";
    $result = $conn->query($query);
}

$students = [];
while ($row = $result->fetch_assoc()) {
    $students[] = [
        'id' => $row['id'],
        'full_name' => $row['full_name'],
        'advisor' => $row['advisor'],
        'school' => $row['school'],
        'position' => $row['position'],
        'required_hours' => $row['required_hours'],
        'completed_hours' => round($row['completed_hours'], 2),
        'remaining_hours' => max(0, $row['required_hours'] - $row['completed_hours'])
    ];
}

echo json_encode(['success' => true, 'students' => $students]);
?>