<?php

// Funció per connectar-se a la base de dades utilitzant un try catch
function connectar() {
    try {
        $connexio = new PDO('mysql:host=localhost;dbname=futbol_actual;charset=utf8', 'root', '');
        $connexio->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return $connexio;
    } catch (PDOException $e) {
        die("Error de connexió: " . $e->getMessage());
    }
}

// Comprova si un correu ja existeix a la taula 'usuaris'
function existeixUsuari($correu) {
    $connexio = connectar();
    $statement = $connexio->prepare("SELECT id FROM usuaris WHERE email = :email LIMIT 1");
    $statement->execute([':email' => $correu]);
    return $statement->fetch() !== false;
}

// Comprova si un nom d'usuari ja existeix a la taula 'usuaris'
function existeixNomUsuari($nom) {
    $connexio = connectar();
    $statement = $connexio->prepare("SELECT id FROM usuaris WHERE nom_usuari = :nom_usuari LIMIT 1");
    $statement->execute([':nom_usuari' => $nom]);
    return $statement->fetch() !== false;
}

// Insereix un nou usuari a la base de dades
function registrarUsuari($nom, $correu, $passHash) {
    $connexio = connectar();
    $statement = $connexio->prepare("INSERT INTO usuaris (nom_usuari, email, contrasenya) VALUES (:nom_usuari, :email, :contrasenya)");
    return $statement->execute([
        ':nom_usuari' => $nom,
        ':email' => $correu,
        ':contrasenya' => $passHash
    ]);
}

// Obté les dades d'un usuari mitjançant el seu correu
function obtenirUsuariPerCorreu($correu) {
    $connexio = connectar();
    $statement = $connexio->prepare("SELECT * FROM usuaris WHERE email = :email LIMIT 1");
    $statement->execute([':email' => $correu]);
    return $statement->fetch(PDO::FETCH_ASSOC);
}
?>