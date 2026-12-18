<?php 
require __DIR__ .'/connexion.php';

if($_SERVER['REQUEST_METHOD'] === '')
$stmt = mysqli_prepare($conn , 'UPDATE apprenants set nom_complet= ? , age= ? where id = ?');



?>

<meta charset="utf-8">
<h1>Modifier un apprenant</h1>
<form method="post">
    <label for="name">Entrer votre nom</label>
    <input type="text" name="nom_complet" value="<?= $appr['nom_complet']?>">
    <label for="age">Entrer votre age</label>
    <input type="number" name="age" value="$appr[age]">

    <button type="submit">Ajouter apprenant</button>
</form>
<a href="index.php">Revenir à la page d'accueil</a>