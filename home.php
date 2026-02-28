<?php
session_start();
include 'db.php';

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit;
}

$user_id = $_SESSION['user_id'];

// Handle create/update
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $nickname = $_POST['nickname'];
    $origin = $_POST['origin'];
    $platform = $_POST['social_platform'];
    $username = $_POST['social_username'];
    $info = $_POST['additional_info'];

    if (isset($_POST['profile_id']) && $_POST['profile_id'] != '') {
        // Update
        $id = $_POST['profile_id'];
        $stmt = $conn->prepare("UPDATE armuzzprofile SET nickname=?, origin=?, social_platform=?, social_username=?, additional_info=? WHERE id=? AND user_id=?");
        $stmt->bind_param("ssssssi", $nickname, $origin, $platform, $username, $info, $id, $user_id);
        $stmt->execute();
    } else {
        // Create
        $stmt = $conn->prepare("INSERT INTO armuzzprofile (user_id, nickname, origin, social_platform, social_username, additional_info) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("isssss", $user_id, $nickname, $origin, $platform, $username, $info);
        $stmt->execute();
    }
    header("Location: home.php");
    exit;
}

// Ambil semua data profil
$stmt = $conn->prepare("SELECT * FROM armuzzprofile WHERE user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();
$profiles = $result->fetch_all(MYSQLI_ASSOC);
?>

<h2>Selamat datang, <?php echo htmlspecialchars($_SESSION['username']); ?>!</h2>
<p><a href="logout.php">Logout</a></p>

<h3>Tambah / Edit Profil Sosial Media</h3>
<form method="post">
    <input type="hidden" name="profile_id" id="profile_id">
    Nama Panggilan: <input type="text" name="nickname" id="nickname" required><br><br>
    Asal: <input type="text" name="origin" id="origin"><br><br>
    Platform Sosmed: <input type="text" name="social_platform" id="social_platform"><br><br>
    Nama Akun: <input type="text" name="social_username" id="social_username"><br><br>
    Info Tambahan: <textarea name="additional_info" id="additional_info"></textarea><br><br>
    <input type="submit" value="Simpan">
</form>

<h3>Daftar Profil</h3>
<?php foreach ($profiles as $profile): ?>
    <div style="border:1px solid #ccc; padding:10px; margin:10px 0;">
        <strong><?php echo htmlspecialchars($profile['nickname']); ?></strong> dari <?php echo htmlspecialchars($profile['origin']); ?><br>
        Sosial Media: <?php echo htmlspecialchars($profile['social_platform']); ?> - @<?php echo htmlspecialchars($profile['social_username']); ?><br>
        Info: <?php echo htmlspecialchars($profile['additional_info']); ?><br>
        <button onclick="editProfile(<?php echo htmlspecialchars(json_encode($profile)); ?>)">Edit</button>
        <a href="delete.php?id=<?php echo $profile['id']; ?>" onclick="return confirm('Hapus profil ini?')">Hapus</a>
    </div>
<?php endforeach; ?>

<script>
function editProfile(profile) {
    document.getElementById('profile_id').value = profile.id;
    document.getElementById('nickname').value = profile.nickname;
    document.getElementById('origin').value = profile.origin;
    document.getElementById('social_platform').value = profile.social_platform;
    document.getElementById('social_username').value = profile.social_username;
    document.getElementById('additional_info').value = profile.additional_info;
}
</script>
