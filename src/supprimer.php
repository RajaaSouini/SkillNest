<?php 
require __DIR__ . "/connexion.php";

if ($_SERVER['REQUEST_METHOD'] === "POST") {
    $id = $_POST['supprimer'];

    $stmt = mysqli_prepare($conn, "DELETE FROM apprenants WHERE id_apprenant = ?");
    mysqli_stmt_bind_param($stmt, "i", $id);
    mysqli_stmt_execute($stmt);

    header("Location: index.php");
    exit;
}