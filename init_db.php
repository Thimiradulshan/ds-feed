<?php
require 'config.php';

// 1. Feedback table
$pdo->exec("
CREATE TABLE IF NOT EXISTS feedback (
    feedbackid INT AUTO_INCREMENT PRIMARY KEY,
    provinceid INT,
    districtid INT,
    dsid INT,
    sectionid INT,
    comment TEXT,
    rate INT,
    feedback_type VARCHAR(50),
    name VARCHAR(100),
    mobile VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
");

// 2. Admin table
$pdo->exec("
CREATE TABLE IF NOT EXISTS admins (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    dsid INT DEFAULT NULL,
    sectionid INT DEFAULT NULL
) ENGINE=InnoDB;
");

// 3. Temporary admin for testing
$temp_admin = 'admin';
$check = $pdo->prepare("SELECT * FROM admins WHERE username = ?");
$check->execute([$temp_admin]);

if($check->rowCount() == 0){
    $password_hash = password_hash('Admin123', PASSWORD_DEFAULT);
    $stmt = $pdo->prepare("INSERT INTO admins (username, password, role, dsid, sectionid) VALUES (?, ?, ?, ?, ?)");
    $stmt->execute([$temp_admin, $password_hash, 'DS Admin', 31, 3]); // Rajanganaya DSID=31, SectionID=3
    echo "Temporary admin created: username=admin, password=Admin123<br>";
} else {
    echo "Temporary admin already exists.<br>";
}

echo "Tables created successfully.";
?>
