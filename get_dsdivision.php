<?php
require 'config.php';
header('Content-Type: application/json');

if(isset($_GET['districtid'])){
    $districtid = $_GET['districtid'];
    $stmt = $pdo->prepare("SELECT dsid, dsname FROM dsdivision WHERE district_id = ?");
    $stmt->execute([$districtid]);
    $dsdivisions = $stmt->fetchAll();
    echo json_encode($dsdivisions);
}
?>
