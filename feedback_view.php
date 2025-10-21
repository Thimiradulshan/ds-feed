<?php
session_start();
require 'config.php';
if(!isset($_SESSION['admin_id'])){
    header('Location: login.php');
    exit;
}

// Fetch feedbacks
$feedbacks = $pdo->query("
    SELECT f.*, p.province_name, d.district_name, ds.dsname, s.section_name
    FROM feedback f
    LEFT JOIN provinces p ON f.provinceid = p.province_id
    LEFT JOIN district d ON f.districtid = d.district_id
    LEFT JOIN dsdivision ds ON f.dsid = ds.dsid
    LEFT JOIN section s ON f.sectionid = s.section_id
    ORDER BY f.created_at DESC
")->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Feedback List</title>
</head>
<body>
<h2>Feedbacks</h2>
<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Mobile</th>
        <th>Province</th>
        <th>District</th>
        <th>DS Division</th>
        <th>Section</th>
        <th>Type</th>
        <th>Rate</th>
        <th>Comment</th>
        <th>Date</th>
    </tr>
    <?php foreach($feedbacks as $f): ?>
    <tr>
        <td><?= $f['feedbackid'] ?></td>
        <td><?= $f['name'] ?></td>
        <td><?= $f['mobile'] ?></td>
        <td><?= $f['province_name'] ?></td>
        <td><?= $f['district_name'] ?></td>
        <td><?= $f['dsname'] ?></td>
        <td><?= $f['section_name'] ?></td>
        <td><?= $f['feedback_type'] ?></td>
        <td><?= $f['rate'] ?></td>
        <td><?= $f['comment'] ?></td>
        <td><?= $f['created_at'] ?></td>
    </tr>
    <?php endforeach; ?>
</table>
</body>
</html>
