<?php

require_once __DIR__.'/../models/Categoria.php';
require_once __DIR__.'/../models/Producto.php';

class CategoriaController {

    public function ver(){

        $idCategoria = $_GET['id'];

        $productoModel = new Producto();

        $idMarca =
        $_GET['marca'] ?? null;
        
        $precio =
        $_GET['precio'] ?? null;
        
        $productos =
        $productoModel
        ->filtrarProductosCategoria(
            $idCategoria,
            $idMarca,
            $precio
        );
        $marcas =
        $productoModel
        ->listarMarcasPorCategoria(
            $idCategoria
        );

        require_once __DIR__ .
        '/../views/categoria/listado.php';

    }

}