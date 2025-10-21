<?php
require 'config.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = $_POST['name'];
    $mobile = $_POST['mobile'];
    $provinceid = $_POST['provinceid'];
    $districtid = $_POST['districtid'];
    $dsid = $_POST['dsid'];
    $sectionid = $_POST['sectionid'];
    $feedback_type = $_POST['feedback_type'];
    $comment = $_POST['comment'];
    $rate = $_POST['rate'];

    $stmt = $pdo->prepare("INSERT INTO feedback (provinceid, districtid, dsid, sectionid, comment, rate, feedback_type, name, mobile) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
    $stmt->execute([$provinceid, $districtid, $dsid, $sectionid, $comment, $rate, $feedback_type, $name, $mobile]);

    echo "Feedback submitted successfully! <a href='index.php'>Submit another</a>";
}
?>
