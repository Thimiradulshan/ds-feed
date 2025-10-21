<?php
require 'config.php';

// Fetch provinces, districts, DS divisions
$provinces = $pdo->query("SELECT * FROM provinces")->fetchAll();
$districts = $pdo->query("SELECT * FROM district")->fetchAll();
$dsdivisions = $pdo->query("SELECT * FROM dsdivision")->fetchAll();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Test Feedback</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="container">
    <h2>Test Mode: Select DS and Language</h2>

    <form action="" method="GET" id="testForm">
        <label>Province (optional):</label>
        <select name="provinceid" id="province">
            <option value="">Select Province</option>
            <?php foreach($provinces as $prov): ?>
                <option value="<?= $prov['province_id'] ?>"><?= htmlspecialchars($prov['province_name']) ?></option>
            <?php endforeach; ?>
        </select>

        <label>District:</label>
        <select name="districtid" id="district">
            <option value="">Select District</option>
            <?php foreach($districts as $dist): ?>
                <option value="<?= $dist['district_id'] ?>"><?= htmlspecialchars($dist['district_name']) ?></option>
            <?php endforeach; ?>
        </select>

        <label>DS Division:</label>
        <select name="dsid" id="dsdivision" required>
            <option value="">Select DS Division</option>
            <?php foreach($dsdivisions as $ds): ?>
                <option value="<?= $ds['dsid'] ?>"><?= htmlspecialchars($ds['dsname']) ?></option>
            <?php endforeach; ?>
        </select>

        <h3>Select Language</h3>
        <div class="language-selection">
            <button type="submit" name="lang" value="eng" class="lang-btn">English</button>
            <button type="submit" name="lang" value="sin" class="lang-btn">සිංහල</button>
            <button type="submit" name="lang" value="tam" class="lang-btn">தமிழ்</button>
        </div>
    </form>
</div>

<?php
// Redirect on submit
if (isset($_GET['dsid']) && isset($_GET['lang'])) {
    $dsid = intval($_GET['dsid']);
    $lang = $_GET['lang'];

    if ($lang === 'eng') {
        header("Location: feedback_eng.php?dsid=$dsid");
    } elseif ($lang === 'sin') {
        header("Location: feedback_sin.php?dsid=$dsid");
    } elseif ($lang === 'tam') {
        header("Location: feedback_tam.php?dsid=$dsid");
    }
    exit;
}
?>
</body>
</html>
