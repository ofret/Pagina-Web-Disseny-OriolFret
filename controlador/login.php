<?php
session_start();
require_once "../model/model.php";

$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $correu = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    $usuari = obtenirUsuariPerCorreu($correu);

    if ($usuari && password_verify($password, $usuari['contrasenya'])) {
        $_SESSION['usuari_id'] = $usuari['id'];
        $_SESSION['usuari_nom'] = $usuari['nom_usuari'];
        $_SESSION['ultim_acces'] = time();

        header('Location: ../index.php');
        exit();
    } else {
        $errors[] = "El correu o la contrasenya són incorrectes.";
    }
}

require_once "../vista/vista-login.php";
?>