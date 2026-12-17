<?php 
// mysqli_connect : se connecte à la base (hôte, utilisateur, mot de passe, base, port)
$conn = mysqli_connect("host.docker.internal" , "root" , "root123", "skillnest", 3306);
mysqli_set_charset($conn , "utf8mb4");
?>