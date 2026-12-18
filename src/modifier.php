<?php 
require __DIR__ . "/connexion.php";

if ($_SERVER['REQUEST_METHOD'] === "POST") {
    $id = $_POST['id'];
    $nom = $_POST['nom_complet'];
    $age = $_POST['age'] === "" ? null : $_POST['age'];

    $stmt = mysqli_prepare($conn, "UPDATE apprenants SET nom_complet = ?, age = ? WHERE id_apprenant = ?");
    mysqli_stmt_bind_param($stmt, "sii", $nom, $age, $id);
    mysqli_stmt_execute($stmt);

    header("Location: index.php");
    exit;
}
              
$a = mysqli_execute_query($conn, "SELECT * FROM apprenants WHERE id_apprenant = ?", [$_GET['id']])
        ->fetch_assoc();
?>               
<meta charset="utf-8">
<h1>Modifier un apprenant</h1>
<form method="post">
    <input type="hidden" name="id" value="<?= $a['id_apprenant'] ?>">

    <label for="name">Nom</label>
    <input type="text" id="name" name="nom_complet" value="<?= htmlspecialchars($a['nom_complet']) ?>" required>

    <label for="age">Âge</label>
    <input type="number" id="age" name="age" value="<?= $a['age'] ?>">

    <button type="submit">Enregistrer</button>
</form>
<a href="index.php">Retour</a>