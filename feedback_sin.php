<?php
require 'config.php';

// Get DS id from URL (from QR code)
$dsid = isset($_GET['dsid']) ? intval($_GET['dsid']) : 0;

// Fetch DS info
$ds = $pdo->prepare("SELECT * FROM dsdivision WHERE dsid = ?");
$ds->execute([$dsid]);
$dsInfo = $ds->fetch(PDO::FETCH_ASSOC);

if (!$dsInfo) {
    die("අවලංගු DS කොට්ඨාශයක්.");
}

// Auto-fill district and province
$districtid = $dsInfo['districtid'];
$provinceid = $dsInfo['provinceid'];

// Fetch sections
$sections = $pdo->query("SELECT * FROM section")->fetchAll();
?>

<!DOCTYPE html>
<html lang="si">
<head>
    <meta charset="UTF-8">
    <title><?= htmlspecialchars($dsInfo['dsname']) ?> - ප්‍රතිචාර පෝරමය</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="container">
    <h2><?= htmlspecialchars($dsInfo['dsname']) ?> - ඔබේ ප්‍රතිචාරය ලබා දෙන්න</h2>

    <form action="submit_feedback.php" method="POST">
        <label>නම:</label>
        <input type="text" name="name" required>

        <label>දුරකථන අංකය:</label>
        <input type="text" name="mobile" required>

        <!-- Hidden fields -->
        <input type="hidden" name="provinceid" value="<?= $provinceid ?>">
        <input type="hidden" name="districtid" value="<?= $districtid ?>">
        <input type="hidden" name="dsid" value="<?= $dsid ?>">

        <!-- Section -->
        <label>අංශය:</label>
        <select name="sectionid" required>
            <?php foreach($sections as $sec): ?>
                <option value="<?= $sec['section_id'] ?>"><?= htmlspecialchars($sec['section_name']) ?></option>
            <?php endforeach; ?>
        </select>

        <label>ප්‍රතිචාර වර්ගය:</label>
        <select name="feedback_type" required>
            <option value="Positive">හොඳ</option>
            <option value="Negative">නරක</option>
            <option value="Suggestion">ඉදිරිපත් කිරීම</option>
        </select>

        <label>ප්‍රතිචාරය:</label>
        <textarea name="comment" rows="4" required></textarea>

        <label>ඇගයීම් (0–10):</label>
        <div class="star-rating" id="star-rating">
            <?php for ($i = 1; $i <= 10; $i++): ?>
                <span class="star" data-value="<?= $i ?>">&#9733;</span>
            <?php endfor; ?>
            <input type="hidden" name="rate" id="rate" required>
            <span id="rating-value" class="rating-value">0</span>
        </div>

        <button type="submit" class="submit-btn">ප්‍රතිචාරය සම්පූර්ණ කරන්න</button>
    </form>
</div>

<div class="footer">
    © 2025 ප්‍රාදේශීය ලේකම් කාර්යාලය
</div>

<script>
// Star rating system
const stars = document.querySelectorAll('.star');
const ratingValue = document.getElementById('rating-value');
const rateInput = document.getElementById('rate');

stars.forEach(star => {
    star.addEventListener('click', () => {
        let value = star.getAttribute('data-value');
        rateInput.value = value;
        ratingValue.textContent = value;

        stars.forEach(s => s.classList.remove('selected'));
        for (let i = 0; i < value; i++) {
            stars[i].classList.add('selected');
        }
    });
});
</script>
</body>
</html>
