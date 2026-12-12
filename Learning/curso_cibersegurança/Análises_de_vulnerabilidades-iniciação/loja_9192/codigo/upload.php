<?php
// Loja de treino — envio da fotografia de perfil.
require "config.php";

$destino = "/var/www/html/imagens/" . $_FILES["foto"]["name"];

if ($_FILES["foto"]["type"] == "image/jpeg") {
    move_uploaded_file($_FILES["foto"]["tmp_name"], $destino);
    echo "Ficheiro guardado em " . $destino;
} else {
    echo "Apenas são aceites imagens JPEG.";
}

$miniatura = $_GET["nome"];
system("convert /var/www/html/imagens/$miniatura -resize 100x100 /var/www/html/mini/$miniatura");
