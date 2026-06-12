<?php

require_once __DIR__ . '/../../config/database.php';

class Pedido {

    private $conexion;

    public function __construct(){

        $db = new Database();

        $this->conexion = $db->conectar();

    }

    public function obtenerDireccion($idUsuario){

        $sql = "SELECT direccion
                FROM usuarios
                WHERE idUsuario = ?";

        $query = $this->conexion->prepare($sql);

        $query->execute([$idUsuario]);

        return $query->fetch(PDO::FETCH_ASSOC);

    }

    public function actualizarDireccion($idUsuario, $direccion){

        $sql = "UPDATE usuarios
                SET direccion = ?
                WHERE idUsuario = ?";

        $query = $this->conexion->prepare($sql);

        $query->execute([
            $direccion,
            $idUsuario
        ]);

    }

    public function crearPedido(
        $idUsuario,
        $total,
        $metodoPago,
        $direccion
    ){

        $sql = "CALL sp_crear_pedido(?,?,?,?)";

        $query = $this->conexion->prepare($sql);

        $query->execute([
            $idUsuario,
            $total,
            $metodoPago,
            $direccion
        ]);

        $pedido = $query->fetch(PDO::FETCH_ASSOC);

        $query->closeCursor();

        return $pedido;

    }

    public function detallePedido(
        $idPedido,
        $idProducto,
        $cantidad
    ){

        $sql = "CALL sp_detalle_pedido(?,?,?)";

        $query = $this->conexion->prepare($sql);

        $query->execute([
            $idPedido,
            $idProducto,
            $cantidad
        ]);

        $query->closeCursor();

    }

    public function registrarPago(
        $idPedido,
        $metodoPago,
        $monto
    ){

        $codigo = "PAY-" . rand(1000,9999);

        $sql = "CALL sp_registrar_pago(?,?,?,?)";

        $query = $this->conexion->prepare($sql);

        $query->execute([
            $idPedido,
            $metodoPago,
            $codigo,
            $monto
        ]);

        $query->closeCursor();

    }
    public function historialCompras($idUsuario){

    $sql = "SELECT
                p.nombreProducto,
                p.imagen,
                dp.precio,
                dp.cantidad,
                pe.fechaPedido
            FROM pedidos pe
            INNER JOIN detalle_pedido dp
                ON pe.idPedido = dp.idPedido
            INNER JOIN productos p
                ON dp.idProducto = p.idProducto
            WHERE pe.idUsuario = ?
            ORDER BY pe.fechaPedido DESC";

    $query = $this->conexion->prepare($sql);

    $query->execute([$idUsuario]);

    return $query->fetchAll(PDO::FETCH_ASSOC);

}

}
