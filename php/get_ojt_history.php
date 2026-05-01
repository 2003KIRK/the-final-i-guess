<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

// Check if super admin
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

// Get filters
$advisor_filter = isset($_GET['advisor']) ? $_GET['advisor'] : '';
$school_filter = isset($_GET['school']) ? $_GET['school'] : '';
$year_filter = isset($_GET['year']) ? $_GET['year'] : '';
$status_filter = isset($_GET['status']) ? $_GET['status'] : '';

// Base query
$query = "SELECT 
            u.id,
            u.full_name,
            u.school,
            u.position,
            u.advisor,
            u.required_hours,
            COALESCE(SUM(al.total_hours_rendered), 0) as completed_hours,
            MIN(al.log_date) as start_date,
            MAX(al.log_date) as last_activity,
            COUNT(al.id) as attendance_days
          FROM users u
          LEFT JOIN attendance_logs al ON u.id = al.user_id
          WHERE 1=1";

$params = [];
$types = "";

if (!empty($advisor_filter)) {
    $query .= " AND u.advisor = ?";
    $params[] = $advisor_filter;
    $types .= "s";
}

if (!empty($school_filter)) {
    $query .= " AND u.school = ?";
    $params[] = $school_filter;
    $types .= "s";
}

$query .= " GROUP BY u.id ORDER BY u.full_name";

$stmt = $conn->prepare($query);
if (!empty($params)) {
    $stmt->bind_param($types, ...$params);
}
$stmt->execute();
$result = $stmt->get_result();

$students = [];
$total_completed_hours = 0;
$active_count = 0;
$completed_count = 0;

while ($row = $result->fetch_assoc()) {
    $completed = round($row['completed_hours'], 2);
    $required = $row['required_hours'];
    $remaining = max(0, $required - $completed);
    $status = ($completed >= $required) ? 'completed' : 'active';
    
    // Apply year filter
    if (!empty($year_filter)) {
        $start_year = $row['start_date'] ? date('Y', strtotime($row['start_date'])) : '';
        if ($start_year != $year_filter) {
            continue;
        }
    }
    
    // Apply status filter
    if (!empty($status_filter) && $status_filter != $status) {
        continue;
    }
    
    if ($status === 'active') {
        $active_count++;
    } else {
        $completed_count++;
    }
    
    $total_completed_hours += $completed;
    
    $students[] = [
        'id' => $row['id'],
        'full_name' => $row['full_name'],
        'school' => $row['school'] ?? 'Not set',
        'position' => $row['position'] ?? 'Not set',
        'advisor' => $row['advisor'] ?? 'Not assigned',
        'required_hours' => $required,
        'completed_hours' => $completed,
        'remaining_hours' => $remaining,
        'start_date' => $row['start_date'] ? date('M d, Y', strtotime($row['start_date'])) : 'N/A',
        'last_activity' => $row['last_activity'] ? date('M d, Y', strtotime($row['last_activity'])) : 'N/A',
        'status' => $status,
        'attendance_days' => $row['attendance_days']
    ];
}

echo json_encode([
    'success' => true,
    'students' => $students,
    'summary' => [
        'total_students' => count($students),
        'active_count' => $active_count,
        'completed_count' => $completed_count,
        'total_hours' => round($total_completed_hours, 2)
    ]
]);
?>