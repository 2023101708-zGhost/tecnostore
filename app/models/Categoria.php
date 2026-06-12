<?php

require_once __DIR__ . '/../../config/database.php';

class Categoria {

    private $conexion;

    public function __construct(){

        $db = new Database();
        $this->conexion = $db->conectar();

    }

    public function listarCategorias(){

        $sql = "SELECT * FROM categorias";

        $query = $this->conexion->prepare($sql);

        $query->execute();

        return $query->fetchAll(PDO::FETCH_ASSOC);

    }
    public function agregar(
    $nombre,
    $descripcion,
    $imagen
){

    $sql = "CALL sp_agregar_categoria(?,?,?)";

    $query = $this->conexion->prepare($sql);

    return $query->execute([
        $nombre,
        $descripcion,
        $imagen
    ]);

}

  public function agregarCategoria(
      $nombre,
      $descripcion
  ){
  
      $sql = "CALL sp_agregar_categoria(?,?)";
  
      $query = $this->conexion->prepare($sql);
  
      return $query->execute([
          $nombre,
          $descripcion
      ]);
  
  }

  public function obtenerCategoria($id){
  
      $sql = "SELECT *
              FROM categorias
              WHERE idCategoria = ?";
  
      $query = $this->conexion->prepare($sql);
  
      $query->execute([$id]);
  
      return $query->fetch(PDO::FETCH_ASSOC);
  
  }
  
  public function actualizarCategoria(
    $id,
    $nombre,
    $descripcion
){

    $sql = "CALL sp_actualizar_categoria(
                ?,?,?
            )";

    $query = $this->conexion->prepare($sql);

    return $query->execute([
        $id,
        $nombre,
        $descripcion
    ]);

}
  
  public function eliminarCategoria($id){

    $sql = "CALL sp_eliminar_categoria(?)";

    $query = $this->conexion->prepare($sql);

    return $query->execute([$id]);

    }

}
