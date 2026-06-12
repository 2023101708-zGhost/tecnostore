<?php

require_once __DIR__ . '/../models/Categoria.php';
require_once __DIR__ . '/../models/Producto.php';
require_once __DIR__ . '/../models/Notificacion.php';

class HomeController {

    public function index(){

        if(!isset($_SESSION['usuario'])){

            header("Location: index.php?url=login");
            exit();

        }

        $categoriaModel = new Categoria();
        $productoModel = new Producto();

        $categorias = $categoriaModel->listarCategorias();

        $productos = $productoModel->listarProductos();
        $notificacionModel = new Notificacion();

        $notificaciones =
        $notificacionModel->listar();

        $totalNotificaciones =
        $notificacionModel->totalPendientes();

        require_once __DIR__ . '/../views/home/home.php';

    }

}
