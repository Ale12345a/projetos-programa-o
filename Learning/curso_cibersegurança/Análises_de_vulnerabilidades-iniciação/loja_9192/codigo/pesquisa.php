<?php
// Loja de treino — pesquisa de artigos.
require "config.php";

$termo = $_GET["q"];

echo "<h2>Resultados para: " . $termo . "</h2>";

echo "<input type='text' name='q' value='" . $termo . "'>";

$resultado = $ligacao->query("SELECT nome, preco FROM produtos WHERE nome LIKE '%$termo%'");

while ($produto = $resultado->fetch_assoc()) {
    echo "<li>" . $produto["nome"] . " — " . $produto["preco"] . " EUR</li>";
}

$pagina = isset($_GET["pagina"]) ? $_GET["pagina"] : "rodape.php";
include $pagina;

//Linha 5 · origem $_GET["q"]: o que escreveste na caixa, que segue no endereço.
//Linha 7 · destino O echo põe o termo no título sem o codificar: o <i>ola</i> sai em itálico (XSS refletido).
//Linha 9 · destino O termo entra no atributo value da caixa, entre plicas: a tua plica fecha- o e o onmouseover corre (XSS).
//Linha 11 · destino O termo é colado na consulta LIKE: injeção de SQL. A loja não a mostra: vê-se no código.
