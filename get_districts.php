<?php
require 'config.php';
header('Content-Type: application/json');

if(isset($_GET['provinceid'])){
    $provinceid = $_GET['provinceid'];
    $stmt = $pdo->prepare("SELECT district_id, district_name FROM district WHERE province_id = ?");
    $stmt->execute([$provinceid]);
    $districts = $stmt->fetchAll();
    echo json_encode($districts);
}
?>
