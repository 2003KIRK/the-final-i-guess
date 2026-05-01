<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$user_id = $_SESSION['user_id'];
$student_id = isset($_GET['student_id']) ? intval($_GET['student_id']) : 0;

if (!$student_id) {
    echo json_encode(['success' => false, 'message' => 'Student ID required']);
    exit;
}

// Check if user is super admin
$super_check = "SELECT is_super_admin FROM advisors WHERE id = ?";
$stmt = $conn->prepare($super_check);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();
$is_super_admin = ($user && $user['is_super_admin'] == 1);

// Get student info
if ($is_super_admin) {
    // Super Admin can view any student
    $student_query = "SELECT id, full_name, school, position FROM users WHERE id = ?";
    $stmt = $conn->prepare($student_query);
    $stmt->bind_param("i", $student_id);
    $stmt->execute();
    $student = $stmt->get_result()->fetch_assoc();
    
    if (!$student) {
        echo json_encode(['success' => false, 'message' => 'Student not found']);
        exit;
    }
} else {
    // Regular advisor - verify student belongs to them
    $advisor_query = "SELECT full_name FROM advisors WHERE id = ?";
    $stmt = $conn->prepare($advisor_query);
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $advisor = $stmt->get_result()->fetch_assoc();
    
    if (!$advisor) {
        echo json_encode(['success' => false, 'message' => 'Advisor not found']);
        exit;
    }
    
    $student_query = "SELECT id, full_name, school, position FROM users WHERE id = ? AND advisor = ?";
    $stmt = $conn->prepare($student_query);
    $stmt->bind_param("is", $student_id, $advisor['full_name']);
    $stmt->execute();
    $student = $stmt->get_result()->fetch_assoc();
    
    if (!$student) {
        echo json_encode(['success' => false, 'message' => 'Unauthorized or student not found']);
        exit;
    }
}

// Get student's requirements
$query = "SELECT requirement_type, file_name, file_path, status, uploaded_at, comments 
          FROM requirements 
          WHERE user_id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("i", $student_id);
$stmt->execute();
$result = $stmt->get_result();

$requirements = [];
// In the loop where you build requirements
while ($row = $result->fetch_assoc()) {
    $file_path = $row['file_path'];
    $file_path = ltrim($file_path, '/');
    $file_path = preg_replace('#/+#', '/', $file_path);
    $full_path = '/TESDA-ATTENDANCE/' . $file_path;
    
    $requirements[$row['requirement_type']] = [
        'file_name' => $row['file_name'],
        'file_path' => $full_path,
        'status' => $row['status'],
        'uploaded_at' => $row['uploaded_at'],
        'comments' => $row['comments'] ?? ''
    ];
}
echo json_encode([
    'success' => true,
    'student_name' => $student['full_name'],
    'student_school' => $student['school'] ?? 'Not set',
    'student_position' => $student['position'] ?? 'Not set',
    'requirements' => $requirements
]);
?>