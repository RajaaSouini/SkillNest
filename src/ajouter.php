<?php 
require __DIR__ . "/connexion.php";
if($_SERVER['REQUEST_METHOD'] === 'POST'){
    $nom = $_POST['nom_complet'];

    $age = $_POST["age"] === "" ? null : $_POST["age"];
    //proteger contre les injections sql
    $stmt = mysqli_prepare($conn, "INSERT INTO apprenants (nom_complet, age) VALUES (?, ?)");
    mysqli_stmt_bind_param($stmt, "si", $nom, $age);
    mysqli_stmt_execute($stmt);

    header("Location: index.php");
    exit;

}

?>
<meta charset="utf-8">
<h1>Ajouter un apprenant</h1>
<form method="post">
    <label for="name">Entrer votre nom</label>
    <input type="text" name="nom_complet">
    <label for="age">Entrer votre age</label>
    <input type="number" name="age">

    <button type="submit">Ajouter apprenant</button>
</form>
<a href="index.php">Revenir à la page d'accueil</a>