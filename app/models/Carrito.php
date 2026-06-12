<?php

require_once __DIR__ . '/../../config/database.php';

class Carrito {

    private $conexion;

    public function __construct(){

        $db = new Database();

        $this->conexion = $db->conectar();

    }

    public function obtenerProductos(){

        if(!isset($_SESSION['carrito'])){

            $_SESSION['carrito'] = [];

        }

        return $_SESSION['carrito'];

    }

    public function agregar($producto){

        if(!isset($_SESSION['carrito'])){

            $_SESSION['carrito'] = [];

        }

        foreach($_SESSION['carrito'] as &$item){

            if($item['idProducto'] == $producto['idProducto']){

                if($item['cantidad'] < $producto['stock']){
                $item['cantidad']++;
                }
                $item['subtotal'] =
                $item['cantidad'] * $item['precio'];

                return;

            }

        }

        $producto['cantidad'] = 1;

        $producto['subtotal'] = $producto['precio'];

        $_SESSION['carrito'][] = $producto;

    }

    public function aumentarCantidad($index){
    
    $stock =
    $_SESSION['carrito'][$index]['stock'];

    $cantidad =
    $_SESSION['carrito'][$index]['cantidad'];

    if($cantidad < $stock){

        $_SESSION['carrito'][$index]['cantidad']++;

        $_SESSION['carrito'][$index]['subtotal'] =

        $_SESSION['carrito'][$index]['cantidad']

        * $_SESSION['carrito'][$index]['precio'];
    }

    }

    public function eliminar($index){

        unset($_SESSION['carrito'][$index]);

        $_SESSION['carrito'] =
        array_values($_SESSION['carrito']);

    }

    public function contarProductos(){

        if(!isset($_SESSION['carrito'])){

            return 0;

        }

        $total = 0;

        foreach($_SESSION['carrito'] as $producto){

            $total += $producto['cantidad'];

        }

        return $total;

    }
   
}