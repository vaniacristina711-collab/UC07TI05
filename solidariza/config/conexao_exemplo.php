<?php
    $host = 'localhost';
    $usuario = 'root';
    $senha = '';
    $banco = 'solidariza';
 
    $conexao = new mysqli($host, $usuario, $senha, $banco);
 
    if($conexao->connect_error){
        die('Erro ao conectar ao banco de dados: ' . $conexao->connect_error);
    }
 
    ?>
 