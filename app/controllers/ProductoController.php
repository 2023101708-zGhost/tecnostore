<?php

require_once __DIR__ . '/../models/Producto.php';
require_once __DIR__ . '/../models/Notificacion.php';

class ProductoController {

    public function detalle(){

    if(!isset($_GET['id'])){

        header("Location: index.php?url=home");
        exit;

    }

    $id = $_GET['id'];

    $productoModel = new Producto();

    $producto =
    $productoModel->obtenerProducto($id);

    $promedio =
    $productoModel->obtenerPromedioCalificacion($id);

    $comentarios =
    $productoModel->listarComentarios($id);

    $compra =
    $productoModel->usuarioComproProducto(
        $_SESSION['idUsuario'],
        $id
    );

    require_once __DIR__ .
    '/../views/producto/detalle.php';

}
public function comentar(){

    $productoModel = new Producto();

    $productoModel->registrarComentario(

        $_SESSION['idUsuario'],
        $_POST['idProducto'],
        $_POST['comentario'],
        $_POST['calificacion']

    );
    $producto =
    $productoModel->obtenerProducto(
        $_POST['idProducto']
    );

    $notificacionModel =
    new Notificacion();

    $notificacionModel->registrar(

        $_SESSION['usuario']
        . " comento el producto "
        . $producto['nombreProducto']

    );
    
    header(
        "Location: index.php?url=detalleProducto&id="
        . $_POST['idProducto']
    );

    exit;

}
public function likeComentario(){

    $productoModel =
    new Producto();

    $productoModel->darLike(

        $_POST['idComentario'],
        $_SESSION['idUsuario']

    );

    header(

        "Location: index.php?url=detalleProducto&id="
        . $_POST['idProducto']

    );

    exit;

}

}