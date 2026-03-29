<?php
require_once __DIR__ . '/config.php';
require_login();
$userId = $_SESSION['user_id'];
$userName = htmlspecialchars($_SESSION['user_name'] ?? '');

if ($_SERVER['REQUEST_METHOD'] === 'POST' && !empty($_POST['new_title'])) {
    $title = sanitize($_POST['new_title']);
    $emptyData = json_encode([]);
    $stmt = $mysqli->prepare('INSERT INTO sheets (user_id, title, data) VALUES (?, ?, ?)');
    $stmt->bind_param('iss', $userId, $title, $emptyData);
    if ($stmt->execute()) {
        header('Location: sheet.php?id=' . $stmt->insert_id);
        exit;
    }
}

$query = $mysqli->prepare('SELECT id, title, created_at, updated_at FROM sheets WHERE user_id = ? ORDER BY updated_at DESC');
$query->bind_param('i', $userId);
$query->execute();
$result = $query->get_result();
?>
<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><title>Dashboard</title>
<style>body{font-family:Arial,sans-serif;max-width:980px;margin:18px auto; padding: 10px;}a{color:#007acc;}table{width:100%;border-collapse:collapse;margin-top:16px;}th,td{padding:8px;border:1px solid #ddd;text-align:left;}form{margin:12px 0;}button{padding:8px 12px;}</style>
</head>
<body>
<h2>Welcome, <?= $userName ?>!</h2>
<p><a href="logout.php">Logout</a></p>
<form method="post">
    <label>Create new spreadsheet title:</label>
    <input type="text" name="new_title" placeholder="Sheet name" required style="width:70%;padding:8px;">
    <button type="submit">Create Spreadsheet</button>
</form>
<h3>Your Sheets</h3>
<?php if ($result && $result->num_rows): ?>
<table>
<tr><th>Title</th><th>Updated</th><th>Actions</th></tr>
<?php while ($row = $result->fetch_assoc()): ?>
<tr>
<td><?= htmlspecialchars($row['title']) ?></td>
<td><?= htmlspecialchars($row['updated_at']) ?></td>
<td><a href="sheet.php?id=<?= $row['id'] ?>">Open</a></td>
</tr>
<?php endwhile; ?>
</table>
<?php else: ?>
<p>No sheets yet.</p>
<?php endif; ?>
</body>
</html>