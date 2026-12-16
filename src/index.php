<?php 
// mysqli_connect : se connecte à la base (hôte, utilisateur, mot de passe, base, port)
$conn = mysqli_connect("host.docker.internal" , "root" , "root123", "skillnest", 3306);

// mysqli_set_charset : pour que les accents et l'arabe s'affichent bien

mysqli_set_charset($conn , "utf8mb4");
// mysqli_query : envoie la requête SQL
$result = mysqli_query($conn , "Select titre,formateur from courses");
echo "<h1>Mes cours</h1>";
// prend un cours à chaque tour du while
// htmlspecialchars : protège l'affichage contre les failles XSS
while ($cours =  mysqli_fetch_assoc($result)){
    echo "<p>" . htmlspecialchars($cours["titre"]) . "-" . htmlspecialchars($cours["formateur"]) . "</p>";
}
// mysqli_close : ferme la connexion
mysqli_close($conn);