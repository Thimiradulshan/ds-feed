<?php
require 'config.php';

// Get DS id from URL (from QR code)
$dsid = isset($_GET['dsid']) ? intval($_GET['dsid']) : 0;

// Fetch DS info
$ds = $pdo->prepare("SELECT * FROM dsdivision WHERE dsid = ?");
$ds->execute([$dsid]);
$dsInfo = $ds->fetch(PDO::FETCH_ASSOC);

if (!$dsInfo) {
    die("செல்லுபடாத DS பிரிவு.");
}

// Auto-fill district and province
$districtid = $dsInfo['districtid'];
$provinceid = $dsInfo['provinceid'];

// Fetch sections
$sections = $pdo->query("SELECT * FROM section")->fetchAll();
?>

<!DOCTYPE html>
<html lang="ta">
<head>
    <meta charset="UTF-8">
    <title><?= htmlspecialchars($dsInfo['dsname']) ?> - கருத்து படிவம்</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="container">
    <h2><?= htmlspecialchars($dsInfo['dsname']) ?> - உங்கள் கருத்தை வழங்கவும்</h2>

    <form action="submit_feedback.php" method="POST">
        <label>பெயர்:</label>
        <input type="text" name="name" required>

        <label>மொபைல்:</label>
        <input type="text" name="mobile" required>

        <!-- Hidden fields -->
        <input type="hidden" name="provinceid" value="<?= $provinceid ?>">
        <input type="hidden" name="districtid" value="<?= $districtid ?>">
        <input type="hidden" name="dsid" value="<?= $dsid ?>">

        <!-- Section -->
        <label>அலகு:</label>
        <select name="sectionid" required>
            <?php foreach($sections as $sec): ?>
                <option value="<?= $sec['section_id'] ?>"><?= htmlspecialchars($sec['section_name']) ?></option>
            <?php endforeach; ?>
        </select>

        <label>கருத்து வகை:</label>
        <select name="feedback_type" required>
            <option value="Positive">நல்லது</option>
            <option value="Negative">தீமை</option>
            <option value="Suggestion">மறுமொழி</option>
        </select>

        <label>கருத்து:</label>
        <textarea name="comment" rows="4" required></textarea>

        <label>மதிப்பீடு (0–10):</label>
        <div class="star-rating" id="star-rating">
            <?php for ($i = 1; $i <= 10; $i++): ?>
                <span class="star" data-value="<?= $i ?>">&#9733;</span>
            <?php endfor; ?>
            <input type="hidden" name="rate" id="rate" required>
            <span id="rating-value" class="rating-value">0</span>
        </div>

        <button type="submit" class="submit-btn">கருத்து சமர்ப்பிக்கவும்</button>
    </form>
</div>

<div class="footer">
    © 2025 மாவட்ட செயலர் அலுவலகம்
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
