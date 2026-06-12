<?php

require_once __DIR__ . '/../models/Categoria.php';
require_once __DIR__ . '/../models/Producto.php';
require_once __DIR__ . '/../models/Notificacion.php';

class AdminController {

    private function verificarAdmin(){

        if($_SESSION['rol'] != 'Administrador'){

            header("Location:index.php?url=home");
            exit;

        }

    }

    public function categorias(){

        $this->verificarAdmin();

        $categoriaModel = new Categoria();

        $categorias =
        $categoriaModel->listarCategorias();
        
        $notificacionModel =
        new Notificacion();
    
        $notificaciones =
        $notificacionModel->listar();
    
        $totalNotificaciones =
        $notificacionModel->totalPendientes();

        require_once __DIR__ .
        '/../views/admin/categorias.php';

    }
    public function guardarCategoria(){

    $this->verificarAdmin();

    $categoriaModel = new Categoria();

    if($_POST['accion'] == 'agregar'){

        $categoriaModel->agregarCategoria(

            $_POST['nombre'],
            $_POST['descripcion']

        );

    }

    if($_POST['accion'] == 'actualizar'){

        $categoriaModel->actualizarCategoria(

            $_POST['idCategoria'],
            $_POST['nombre'],
            $_POST['descripcion']

        );

    }

    header("Location:index.php?url=adminCategorias");

}
public function eliminarCategoria(){

    $this->verificarAdmin();

    $categoriaModel = new Categoria();

    $categoriaModel->eliminarCategoria(

        $_GET['id']

    );

    header("Location:index.php?url=adminCategorias");

}
public function productos(){

    $this->verificarAdmin();

    $productoModel = new Producto();

    $productos =
    $productoModel->listarProductosAdmin();

    $categorias =
    $productoModel->listarCategorias();

    $marcas =
    $productoModel->listarMarcas();
    
    $notificacionModel =
    new Notificacion();

    $notificaciones =
    $notificacionModel->listar();

    $totalNotificaciones =
    $notificacionModel->totalPendientes();

    require_once __DIR__ .
    '/../views/admin/productos.php';

}
public function guardarProducto(){

    $this->verificarAdmin();

    $productoModel = new Producto();

    if($_POST['accion'] == 'agregar'){

        $productoModel->agregarProducto([

            'nombre' => $_POST['nombre'],
            'descripcion' => $_POST['descripcion'],
            'precio' => $_POST['precio'],
            'stock' => $_POST['stock'],
            'imagen' => $_POST['imagen'],
            'descuento' => $_POST['descuento'],
            'garantia' => $_POST['garantia'],
            'categoria' => $_POST['categoria'],
            'marca' => $_POST['marca']

        ]);

    }

    if($_POST['accion'] == 'actualizar'){

        $productoModel->actualizarProducto([

            'idProducto' => $_POST['idProducto'],
            'nombre' => $_POST['nombre'],
            'descripcion' => $_POST['descripcion'],
            'precio' => $_POST['precio'],
            'stock' => $_POST['stock']

        ]);

    }

    header("Location:index.php?url=adminProductos");

}
  public function eliminarProducto(){
  
      $this->verificarAdmin();
  
      $productoModel = new Producto();
  
      $productoModel->eliminarProducto(
  
          $_GET['id']
  
      );
  
      header("Location:index.php?url=adminProductos");
  
  }
  public function leerNotificaciones(){
  
      $this->verificarAdmin();
  
      $notificacionModel =
      new Notificacion();
  
      $notificacionModel->marcarLeidas();
  
      header("Location:index.php?url=home");
  
  }
  public function responderComentario(){

    $this->verificarAdmin();

    $productoModel = new Producto();

    $productoModel->responderComentario(

        $_POST['idComentario'],
        $_POST['respuesta']

    );

    header(
        "Location:index.php?url=detalleProducto&id="
        . $_POST['idProducto']
    );

    }
}