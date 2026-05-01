<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$user_id = $_SESSION['user_id'];

// Check if user is super admin
$super_check = "SELECT is_super_admin FROM advisors WHERE id = ?";
$stmt = $conn->prepare($super_check);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();
$is_super_admin = ($user && $user['is_super_admin'] == 1);

if ($is_super_admin) {
    // Super Admin sees ALL students
    $query = "SELECT u.id, u.full_name, u.school, u.position, u.required_hours, u.advisor,
                     COALESCE(SUM(al.total_hours_rendered), 0) as completed_hours
              FROM users u
              LEFT JOIN attendance_logs al ON u.id = al.user_id
              GROUP BY u.id
              ORDER BY u.full_name";
    $result = $conn->query($query);
} else {
    // Regular advisor sees only their students
    $advisor_query = "SELECT full_name FROM advisors WHERE id = ?";
    $stmt = $conn->prepare($advisor_query);
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $advisor_result = $stmt->get_result();
    $advisor = $advisor_result->fetch_assoc();
    
    if (!$advisor) {
        echo json_encode(['success' => false, 'message' => 'Advisor not found']);
        exit;
    }
    
    $advisor_name = $advisor['full_name'];
    
    $query = "SELECT u.id, u.full_name, u.school, u.position, u.required_hours,
                     COALESCE(SUM(al.total_hours_rendered), 0) as completed_hours
              FROM users u
              LEFT JOIN attendance_logs al ON u.id = al.user_id
              WHERE u.advisor = ?
              GROUP BY u.id
              ORDER BY u.full_name";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("s", $advisor_name);
    $stmt->execute();
    $result = $stmt->get_result();
}

$students = [];
while ($row = $result->fetch_assoc()) {
    $students[] = [
        'id' => $row['id'],
        'full_name' => $row['full_name'],
        'school' => $row['school'] ?? 'Not set',
        'position' => $row['position'] ?? 'Not set',
        'advisor' => $row['advisor'] ?? 'Not assigned',
        'required_hours' => $row['required_hours'],
        'completed_hours' => round($row['completed_hours'], 2),
        'remaining_hours' => max(0, $row['required_hours'] - round($row['completed_hours'], 2))
    ];
}

echo json_encode(['success' => true, 'students' => $students]);
?>