<?php
session_start();
if(!isset($_SESSION['admin_id'])){
    header('Location: login.php');
    exit;
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
</head>
<body>
<h2>Welcome, <?= $_SESSION['username'] ?></h2>
<ul>
    <li><a href="feedback_view.php">View Feedback</a></li>
    <li><a href="logout.php">Logout</a></li>
</ul>
</body>
</html>
