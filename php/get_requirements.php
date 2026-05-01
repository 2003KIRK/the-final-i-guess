<?php
include 'config.php';
header('Content-Type: application/json');

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$user_id = $_SESSION['user_id'];

$query = "SELECT requirement_type, file_name, file_path, status, uploaded_at, comments 
          FROM requirements 
          WHERE user_id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();

$requirements = [
    'endorsement' => null,
    'moa' => null,
    'intent' => null
];

while ($row = $result->fetch_assoc()) {
    $type = $row['requirement_type'];
    if ($type === 'endorsement_letter') $type = 'endorsement';
    if ($type === 'intent_letter') $type = 'intent';
    
    // Fix the file path - remove any duplicate slashes and ensure correct format
    $file_path = $row['file_path'];
    // Remove leading slash if exists
    $file_path = ltrim($file_path, '/');
    // Remove any duplicate slashes
    $file_path = preg_replace('#/+#', '/', $file_path);
    // Make it relative to the project root
    $full_path = '/TESDA-ATTENDANCE/' . $file_path;
    
    $requirements[$type] = [
        'file_name' => $row['file_name'],
        'file_path' => $full_path,
        'status' => $row['status'],
        'uploaded_at' => $row['uploaded_at'],
        'comments' => $row['comments'] ?? ''
    ];
}

echo json_encode(['success' => true, 'requirements' => $requirements]);
?>