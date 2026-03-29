<?php
require_once __DIR__ . '/config.php';
require_login();

header('Content-Type: application/json');
$data = json_decode(file_get_contents('php://input'), true);
if (!$data) {
    echo json_encode(['success' => false, 'error' => 'Invalid payload']);
    exit;
}
$id = isset($data['id']) ? (int)$data['id'] : 0;
$title = isset($data['title']) ? trim($data['title']) : 'Untitled';
$sheetData = isset($data['data']) ? $data['data'] : '';

if (!$id || $title === '') {
    echo json_encode(['success' => false, 'error' => 'Invalid sheet id or title']);
    exit;
}

if ($sheetData === '') {
    $sheetData = json_encode([]);
}

if (!is_string($sheetData)) {
    $sheetData = json_encode($sheetData);
}

$stmt = $mysqli->prepare('UPDATE sheets SET title = ?, data = ? WHERE id = ? AND user_id = ?');
$stmt->bind_param('ssii', $title, $sheetData, $id, $_SESSION['user_id']);

if ($stmt->execute()) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'error' => 'Database save failed']);
}
