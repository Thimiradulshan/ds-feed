<?php
require 'config.php';

// Get DS id from QR code (or ?dsid= query param for testing)
$dsid = isset($_GET['dsid']) ? intval($_GET['dsid']) : 0;

// Fetch DS info
$ds = $pdo->prepare("SELECT * FROM dsdivision WHERE dsid = ?");
$ds->execute([$dsid]);
$dsInfo = $ds->fetch(PDO::FETCH_ASSOC);

// If no DS found, show default message
$dsName = $dsInfo ? $dsInfo['dsname'] : "Unknown DS Division";
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><?= htmlspecialchars($dsName) ?> - Feedback</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="container">
    <!-- DS Logo Placeholder -->
    <div class="ds-logo"></div>

    <!-- DS Name -->
    <h2><?= htmlspecialchars($dsName) ?></h2>

    <!-- Language Selection -->
    <div class="language-selection">
        <a href="feedback_eng.php?dsid=<?= $dsid ?>">English</a>
        <a href="feedback_sin.php?dsid=<?= $dsid ?>">සිංහල</a>
        <a href="feedback_tam.php?dsid=<?= $dsid ?>">தமிழ்</a>
    </div>
</div>
<a href="admin_login.php" class="admin-btn">🔒 Admin Login</a>

<div class="footer">
    © 2025 Divisional Secretariat Feedback System
</div>
</body>
</html>
