<?php
session_start();
require 'config.php';

if (!isset($_SESSION['admin_id'])) {
    header("Location: admin_login.php");
    exit;
}

$role = $_SESSION['role'];
$dsid = $_SESSION['dsid'];
$sectionid = $_SESSION['sectionid'];

// Role-based filtering
$query = "SELECT * FROM feedback WHERE 1=1";
$params = [];

if ($role === 'admin') {
    $query .= " AND dsid = ? AND sectionid = ?";
    $params = [$dsid, $sectionid];
} elseif ($role === 'DS_Admin') {
    $query .= " AND dsid = ?";
    $params = [$dsid];
} elseif ($role === 'Super_Admin') {
    // full access
} else {
    // no role = deny
    $query .= " AND 0=1";
}

$stmt = $pdo->prepare($query);
$stmt->execute($params);
$feedbacks = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; padding:20px; background:#f4f4f4; }
        table { width:100%; border-collapse:collapse; margin-top:20px; background:white; border-radius:8px; overflow:hidden; box-shadow:0 0 5px rgba(0,0,0,0.1); }
        th, td { padding:10px; text-align:left; border-bottom:1px solid #ddd; }
        th { background:#007bff; color:white; }
        tr:hover { background:#f1f1f1; }
        .logout { float:right; }
    </style>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <h2>Welcome, <?= htmlspecialchars($_SESSION['username']) ?> (<?= htmlspecialchars($role) ?>)</h2>
    <a href="admin_logout.php" class="logout-btn">Logout</a>

    <table>
        <tr>
            <th>ID</th>
            <th>Feedback Type</th>
            <th>Rate</th>
            <th>Comment</th>
            <th>Name</th>
            <th>Mobile</th>
            <th>DSID</th>
            <th>Section ID</th>
        </tr>
        <?php if (!$feedbacks): ?>
            <tr><td colspan="8" align="center">No feedback available</td></tr>
        <?php else: ?>
            <?php foreach ($feedbacks as $fb): ?>
                <tr>
                    <td><?= $fb['feedbackid'] ?></td>
                    <td><?= htmlspecialchars($fb['feedback_type']) ?></td>
                    <td><?= htmlspecialchars($fb['rate']) ?></td>
                    <td><?= htmlspecialchars($fb['comment']) ?></td>
                    <td><?= htmlspecialchars($fb['name']) ?></td>
                    <td><?= htmlspecialchars($fb['mobile']) ?></td>
                    <td><?= htmlspecialchars($fb['dsid']) ?></td>
                    <td><?= htmlspecialchars($fb['sectionid']) ?></td>
                </tr>
            <?php endforeach; ?>
        <?php endif; ?>
    </table>
</body>
</html>
