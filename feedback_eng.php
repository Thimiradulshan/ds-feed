<?php
require 'config.php';

// Get DS id from URL (from QR code)
$dsid = isset($_GET['dsid']) ? intval($_GET['dsid']) : 0;

// Fetch DS info
$ds = $pdo->prepare("SELECT * FROM dsdivision WHERE dsid = ?");
$ds->execute([$dsid]);
$dsInfo = $ds->fetch(PDO::FETCH_ASSOC);

if (!$dsInfo) {
    die("Invalid DS Division.");
}

// Auto-fill district and province
$districtid = $dsInfo['districtid'];
$provinceid = $dsInfo['provinceid'];

// Fetch sections
$sections = $pdo->query("SELECT * FROM section")->fetchAll();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><?= htmlspecialchars($dsInfo['dsname']) ?> - Feedback</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="container">
    <h2><?= htmlspecialchars($dsInfo['dsname']) ?> - Submit Your Feedback</h2>

    <form action="submit_feedback.php" method="POST">
        <label>Name:</label>
        <input type="text" name="name" required>

        <label>Mobile:</label>
        <input type="text" name="mobile" required>

        <!-- Province is hidden -->
        <input type="hidden" name="provinceid" value="<?= $provinceid ?>">

        <!-- District auto-selected (hidden) -->
        <input type="hidden" name="districtid" value="<?= $districtid ?>">

        <!-- DS Division auto-selected (hidden) -->
        <input type="hidden" name="dsid" value="<?= $dsid ?>">

        <!-- Section dropdown visible -->
        <label>Section:</label>
        <select name="sectionid" required>
            <?php foreach($sections as $sec): ?>
                <option value="<?= $sec['section_id'] ?>"><?= htmlspecialchars($sec['section_name']) ?></option>
            <?php endforeach; ?>
        </select>

        <label>Feedback Type:</label>
        <select name="feedback_type" required>
            <option value="Positive">Positive</option>
            <option value="Negative">Negative</option>
            <option value="Suggestion">Suggestion</option>
        </select>

        <label>Comment:</label>
        <textarea name="comment" rows="4" required></textarea>

        <label>Rate (0–10):</label>
        <div class="star-rating" id="star-rating">
            <?php for ($i = 1; $i <= 10; $i++): ?>
                <span class="star" data-value="<?= $i ?>">&#9733;</span>
            <?php endfor; ?>
            <input type="hidden" name="rate" id="rate" required>
            <span id="rating-value" class="rating-value">0</span>
        </div>

        <button type="submit" class="submit-btn">Submit Feedback</button>
    </form>
</div>

<div class="footer">
    © 2025 Divisional Secretariat Feedback System
</div>

<script>
// ---- Star rating system ----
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
