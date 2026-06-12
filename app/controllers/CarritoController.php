<?php

require_once __DIR__ . '/../models/Carrito.php';
require_once __DIR__ . '/../models/Producto.php';

class CarritoController {

    public function index(){

        $carritoModel = new Carrito();

        $productos = $carritoModel->obtenerProductos();

        require_once __DIR__ . '/../views/carrito/carrito.php';

    }

    public function agregar(){

        $id = $_POST['idProducto'];

        $productoModel = new Producto();

        $producto = $productoModel->obtenerProducto($id);

        $carritoModel = new Carrito();

        $carritoModel->agregar($producto);

        header("Location: index.php?url=carrito");

    }

    public function eliminar(){

        $index = $_GET['index'];

        $carritoModel = new Carrito();

        $carritoModel->eliminar($index);

        header("Location: index.php?url=carrito");

    }
    public function aumentar(){

    $index = $_GET['index'];

    $carritoModel = new Carrito();

    $carritoModel->aumentarCantidad($index);

    header("Location: index.php?url=carrito");

    }
    
    public function procesarCompra(){

    if(!isset($_SESSION['carrito'])){

        header("Location: index.php?url=carrito");
        exit;

    }

    $metodoPago = $_POST['metodoPago'];

    $direccion = $_SESSION['direccion'];

    if($_POST['confirmarDireccion'] == 'no'){

        $direccion = $_POST['nuevaDireccion'];

    }

    $carrito = $_SESSION['carrito'];

    $total = 0;

    foreach($carrito as $producto){

        $total += $producto['subtotal'];

    }

    require_once __DIR__ . '/../models/Pedido.php';

    $pedidoModel = new Pedido();

    $idPedido = $pedidoModel->crearPedido(

        $_SESSION['idUsuario'],
        $total,
        $metodoPago,
        $direccion

    );

    foreach($carrito as $producto){

        $pedidoModel->detallePedido(

            $idPedido,
            $producto['idProducto'],
            $producto['cantidad']

        );

    }

    if($_POST['confirmarDireccion'] == 'no'){

        $pedidoModel->actualizarDireccion(

            $_SESSION['idUsuario'],
            $direccion

        );

        $_SESSION['direccion'] = $direccion;

    }

    unset($_SESSION['carrito']);

    header("Location: index.php?url=home");

}

}