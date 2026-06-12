<?php

require_once __DIR__ . '/../models/Pedido.php';
require_once __DIR__ . '/../models/Carrito.php';
require_once __DIR__ . '/../models/Notificacion.php';

class PedidoController {

    public function checkout(){

        $pedidoModel = new Pedido();

        $direccion =
        $pedidoModel->obtenerDireccion(
            $_SESSION['idUsuario']
        );

        require_once __DIR__ .
        '/../views/pedido/checkout.php';

    }
    public function historial(){

    $pedidoModel = new Pedido();

    $compras =
    $pedidoModel->historialCompras(
        $_SESSION['idUsuario']
    );

    require_once __DIR__ .
    '/../views/pedido/historial.php';

}

   public function finalizar(){

    $metodoPago = $_POST['metodoPago'];

    $pedidoModel = new Pedido();

    $direccionActual =
    $pedidoModel->obtenerDireccion(
        $_SESSION['idUsuario']
    );

    $direccion = $direccionActual['direccion'];

    if($_POST['confirmarDireccion'] == 'no'){

        $direccion = $_POST['nuevaDireccion'];

        $pedidoModel->actualizarDireccion(
            $_SESSION['idUsuario'],
            $direccion
        );

    }

    $carrito = $_SESSION['carrito'];

    $total = 0;

    foreach($carrito as $producto){

        $total += $producto['subtotal'];

    }

    $pedido =
    $pedidoModel->crearPedido(
        $_SESSION['idUsuario'],
        $total,
        $metodoPago,
        $direccion
    );

    $idPedido = $pedido['idPedido'];

    foreach($carrito as $producto){

        $pedidoModel->detallePedido(
            $idPedido,
            $producto['idProducto'],
            $producto['cantidad']
        );

    }

    $pedidoModel->registrarPago(
        $idPedido,
        $metodoPago,
        $total
    );
    $notificacionModel = new Notificacion();

    $notificacionModel->registrar(
        $_SESSION['usuario']
        . " realizo una compra por S/ "
        . number_format($total,2)
    );

    unset($_SESSION['carrito']);
    $_SESSION['compraExitosa'] =
    "¡La compra fue realizada correctamente!";
    
    header("Location: index.php?url=home");
    exit;
}

}

