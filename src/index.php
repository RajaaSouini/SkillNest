<?php 
require __DIR__ . "/connexion.php";
    
// mysqli_query : envoie la requête SQL
$result = mysqli_query($conn , "Select id_apprenant ,nom_complet,age from apprenants");
echo "<h1>Les apprenants</h1>";

echo "<table border='1'>";
echo "<tr><th>Le nom de l'apprenant</th><th>l'age de l'apprenant</th><th>Actions</th></tr>";
// prend un cours à chaque tour du while

while ($appr =  mysqli_fetch_assoc($result)){
    echo "<tr>";
    echo "<td>" . $appr["nom_complet"] . "</td>";
    echo "<td>" . $appr["age"] . "</td>";
    echo "<td>
            <form method='post' action='supprimer.php' style='display:inline'>
                <button name='supprimer' value='" . $appr['id_apprenant'] . "'>Supprimer</button>
            </form>
            <form method='get' action='modifier.php' style='display:inline'>
                <button name='id' value='" . $appr['id_apprenant'] . "'>Modifier</button>
            </form>
          </td>";
    echo "</tr>";
}

echo "</table>";
// mysqli_close : ferme la connexion
mysqli_close($conn); 
?>
<a href="ajouter.php">Ajouter un apprenant</a>