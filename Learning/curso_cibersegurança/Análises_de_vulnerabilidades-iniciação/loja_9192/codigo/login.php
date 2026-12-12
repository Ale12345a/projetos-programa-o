<?php
// Loja de treino — autenticação.
require "config.php";

session_start();

$utilizador = $_POST["utilizador"];
$password   = $_POST["password"];

$consulta = "SELECT id, nome, perfil FROM utilizadores
             WHERE utilizador = '$utilizador' AND password = '" . md5($password) . "'";

$resultado = $ligacao->query($consulta);

if ($resultado && $resultado->num_rows > 0) {
    $linha = $resultado->fetch_assoc();

    $_SESSION["id"] = $linha["id"];
    $_SESSION["perfil"] = $linha["perfil"];

    setcookie("lembrar", $linha["id"], time() + 31536000);

    header("Location: /perfil.php?id=" . $linha["id"]);
} else {
    if ($DEBUG) {
        echo "Erro na consulta: " . $ligacao->error . "<br>";
        echo "Consulta executada: " . $consulta;
    }
    echo "Utilizador ou password incorretos.";
}

//1 entra: o campo utilizador
//2 vai para: a consulta à base de dados
//3 é tratado?: não, é colado entre plicas
//4 se hostil: admin' -- entra como admin
//5 evidência: a consulta e a resposta da loja
