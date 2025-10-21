<?php
// init_admin.php
require 'config.php';

// Ensure table exists (uses your provided schema)
$pdo->exec("
CREATE TABLE IF NOT EXISTS admins (
  admin_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role VARCHAR(50) DEFAULT 'admin',
  dsid INT DEFAULT NULL,
  sectionid INT DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
");

// Check if admin exists
$stmt = $pdo->prepare("SELECT * FROM admins WHERE username = ?");
$stmt->execute(['admin']);

if ($stmt->rowCount() === 0) {
    $hash = password_hash('Admin123', PASSWORD_DEFAULT);

    $insert = $pdo->prepare("
        INSERT INTO admins (username, password, role, dsid, sectionid)
        VALUES (?, ?, ?, ?, ?)
    ");
    $insert->execute([
        'admin',
        $hash,
        'Section_Admin',
        31, // Rajanganaya D.S.
        3   // Section ID
    ]);

    echo "✅ Temporary admin created successfully.<br>";
    echo "Username: admin<br>Password: Admin123<br>Role: Section_Admin<br>DSID: 31<br>SectionID: 3<br>";
} else {
    echo "⚠️ Admin 'admin' already exists. No changes made.<br>";
}

echo "<hr><a href='admin_login.php'>Go to Admin Login</a>";
