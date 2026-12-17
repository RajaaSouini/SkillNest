<?php 
// mysqli_connect : se connecte à la base (hôte, utilisateur, mot de passe, base, port)
$conn = mysqli_connect("host.docker.internal" , "root" , "root123", "skillnest", 3306);

// mysqli_set_charset : pour que les accents et l'arabe s'affichent bien

mysqli_set_charset($conn , "utf8mb4");
// mysqli_query : envoie la requête SQL
$result = mysqli_query($conn , "Select titre,formateur from courses");
echo "<h1>Mes cours</h1>";

echo "<table border='1'>";
echo "<tr><th>Titre</th><th>Formateur</th></tr>";
// prend un cours à chaque tour du while

while ($cours =  mysqli_fetch_assoc($result)){
    echo "<tr>";
    echo "<td>" . $cours["titre"] . "</td>";
    echo "<td>" . $cours["formateur"] . "</td>";
    echo "</tr>";
}

echo "</table>";
// mysqli_close : ferme la connexion
mysqli_close($conn); 