<?php
// Loja de treino — perfil do cliente.
require "config.php";

session_start();

$id = $_GET["id"];

$resultado = $ligacao->query("SELECT nome, email, morada, nif FROM utilizadores WHERE id = $id");
$cliente = $resultado->fetch_assoc();

echo "<h1>Perfil de " . $cliente["nome"] . "</h1>";
echo "<p>Email: " . $cliente["email"] . "</p>";
echo "<p>Morada: " . $cliente["morada"] . "</p>";
echo "<p>NIF: " . $cliente["nif"] . "</p>";

if (isset($_GET["novo_email"])) {
    $novo = $_GET["novo_email"];
    $ligacao->query("UPDATE utilizadores SET email = '$novo' WHERE id = $id");
    echo "<p>Email alterado para " . $novo . "</p>";
}

if (isset($_GET["accao"]) && $_GET["accao"] == "apagar") {
    $ligacao->query("DELETE FROM utilizadores WHERE id = $id");
    echo "<p>Conta apagada.</p>";
}
