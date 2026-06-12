<?php

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../config/MongoConnection.php';

class Producto {

    private $conexion;

    public function __construct(){

        $db = new Database();
        $this->conexion = $db->conectar();

    }

    public function listarProductos(){

    $sql = "SELECT
                p.idProducto,
                p.nombreProducto,
                p.descripcion,
                p.precio,
                p.stock,
                p.descuento,
                p.garantia,
                p.imagen,
                c.nombreCategoria,
                m.nombreMarca
            FROM productos p

            INNER JOIN categorias c
                ON p.idCategoria = c.idCategoria

            INNER JOIN marcas m
                ON p.idMarca = m.idMarca

            WHERE p.estado = TRUE";

    $query = $this->conexion->prepare($sql);

    $query->execute();

    $productos =
    $query->fetchAll(PDO::FETCH_ASSOC);

    $db =
    MongoConnection::conectar();

    foreach($productos as &$producto){

        $comentarios =
        $db->comentarios
        ->find([

            'idProducto' =>
            (int)$producto['idProducto']

        ])
        ->toArray();

        $totalComentarios =
        count($comentarios);

        $promedio = 0;

        if($totalComentarios > 0){

            $suma = 0;

            foreach($comentarios as $c){

                $suma +=
                $c['calificacion'];

            }

            $promedio =
            round(
                $suma /
                $totalComentarios,
                1
            );

        }

        $producto['promedio'] =
        $promedio;

        $producto['totalComentarios'] =
        $totalComentarios;

    }

    return $productos;

}
  public function listarProductosAdmin(){
  
      $sql = "SELECT
                  p.*,
                  c.nombreCategoria,
                  m.nombreMarca
              FROM productos p
              INNER JOIN categorias c
                  ON p.idCategoria = c.idCategoria
              INNER JOIN marcas m
                  ON p.idMarca = m.idMarca
              ORDER BY p.idProducto DESC";
  
      $query = $this->conexion->prepare($sql);
      $query->execute();
  
      return $query->fetchAll(PDO::FETCH_ASSOC);
  
  }
    
    public function obtenerProducto($id){

        $sql = "SELECT
                    p.*,
                    c.nombreCategoria,
                    m.nombreMarca
                FROM productos p
                INNER JOIN categorias c
                    ON p.idCategoria = c.idCategoria
                INNER JOIN marcas m
                    ON p.idMarca = m.idMarca
                WHERE p.idProducto = ?";

        $query = $this->conexion->prepare($sql);

        $query->execute([$id]);

        return $query->fetch(PDO::FETCH_ASSOC);

    }
    public function obtenerProductosPorCategoria(
    $idCategoria
){

    $sql = "SELECT
                p.idProducto,
                p.nombreProducto,
                p.descripcion,
                p.precio,
                p.stock,
                p.imagen,
                m.nombreMarca
            FROM productos p

            INNER JOIN marcas m
                ON p.idMarca = m.idMarca

            WHERE p.estado = TRUE
            AND p.idCategoria = ?";

    $query = $this->conexion->prepare($sql);

    $query->execute([$idCategoria]);

    return $query->fetchAll(PDO::FETCH_ASSOC);

}
public function obtenerMarcasCategoria(
    $idCategoria
){

    $sql = "SELECT DISTINCT
                m.idMarca,
                m.nombreMarca
            FROM productos p

            INNER JOIN marcas m
                ON p.idMarca = m.idMarca

            WHERE p.idCategoria = ?
            AND p.estado = TRUE";

    $query = $this->conexion->prepare($sql);

    $query->execute([$idCategoria]);

    return $query->fetchAll(PDO::FETCH_ASSOC);

}
public function filtrarProductosCategoria(
    $idCategoria,
    $idMarca = null,
    $precioMax = null
){

    $sql = "
        SELECT
            p.idProducto,
            p.nombreProducto,
            p.descripcion,
            p.precio,
            p.stock,
            p.imagen,
            m.nombreMarca
        FROM productos p

        INNER JOIN marcas m
            ON p.idMarca = m.idMarca

        WHERE p.estado = TRUE
        AND p.idCategoria = ?
    ";

    $params = [$idCategoria];

    if($idMarca){

        $sql .= " AND p.idMarca = ?";

        $params[] = $idMarca;

    }

    if($precioMax){

        $sql .= " AND p.precio <= ?";

        $params[] = $precioMax;

    }

    $query = $this->conexion->prepare($sql);

    $query->execute($params);

    return $query->fetchAll(PDO::FETCH_ASSOC);

}

  public function obtenerPromedioCalificacion(
    $idProducto
){

    $db =
    MongoConnection::conectar();

    $comentarios =
    $db->comentarios
    ->find([
        'idProducto' =>
        (int)$idProducto
    ])
    ->toArray();

    if(count($comentarios) == 0){

        return [
            'promedio' => 0
        ];

    }

    $total = 0;

    foreach($comentarios as $c){

        $total +=
        $c['calificacion'];

    }

    return [

        'promedio' =>
        round(
            $total /
            count($comentarios),
            1
        )

    ];

}

public function listarComentarios(
    $idProducto
){

    $db =
    MongoConnection::conectar();

    $comentarios =
    $db->comentarios
    ->find(

        [
            'idProducto' =>
            (int)$idProducto
        ],

        [
            'sort' => [
                'fechaComentario' => -1
            ]
        ]

    )
    ->toArray();

    foreach($comentarios as &$c){

        $sql =
        "SELECT nombres,
                apellidos
         FROM usuarios
         WHERE idUsuario = ?";

        $query =
        $this->conexion->prepare($sql);

        $query->execute([
            $c['idUsuario']
        ]);

        $usuario =
        $query->fetch(
            PDO::FETCH_ASSOC
        );

        $c['nombres'] =
        $usuario['nombres'];

        $c['apellidos'] =
        $usuario['apellidos'];

    }

    return $comentarios;

}

public function usuarioComproProducto(
    $idUsuario,
    $idProducto
){

    $sql = "SELECT COUNT(*) total
            FROM pedidos p
            INNER JOIN detalle_pedido dp
                ON p.idPedido = dp.idPedido
            WHERE p.idUsuario = ?
            AND dp.idProducto = ?";

    $query = $this->conexion->prepare($sql);

    $query->execute([
        $idUsuario,
        $idProducto
    ]);

    return $query->fetch(PDO::FETCH_ASSOC);

}

public function registrarComentario(
    $idUsuario,
    $idProducto,
    $comentario,
    $calificacion
){

    $db =
    MongoConnection::conectar();

    $db->comentarios->insertOne([

        'idUsuario' => (int)$idUsuario,
        'idProducto' => (int)$idProducto,
        'comentario' => $comentario,
        'calificacion' => (int)$calificacion,
        
        'likes' => 0,
        'usuariosLike' => [],
        
        'fechaComentario' =>
        new MongoDB\BSON\UTCDateTime(),

        'respuestaAdmin' => '',
        'fechaRespuesta' => null

    ]);

}
public function listarCategorias(){

    $sql = "SELECT * FROM categorias";

    $query = $this->conexion->prepare($sql);
    $query->execute();

    return $query->fetchAll(PDO::FETCH_ASSOC);

}
public function listarMarcasPorCategoria(
    $idCategoria
){

    $sql = "SELECT DISTINCT
                m.idMarca,
                m.nombreMarca
            FROM productos p
            INNER JOIN marcas m
                ON p.idMarca = m.idMarca
            WHERE p.idCategoria = ?
            AND p.estado = TRUE
            ORDER BY m.nombreMarca";

    $query =
    $this->conexion->prepare($sql);

    $query->execute([
        $idCategoria
    ]);

    return $query->fetchAll(
        PDO::FETCH_ASSOC
    );

}
public function agregarProducto($datos){

    $sql = "CALL sp_agregar_producto(
                ?,?,?,?,?,?,?,?,?
            )";

    $query = $this->conexion->prepare($sql);

    return $query->execute([

        $datos['nombre'],
        $datos['descripcion'],
        $datos['precio'],
        $datos['stock'],
        $datos['imagen'],
        $datos['descuento'],
        $datos['garantia'],
        $datos['categoria'],
        $datos['marca']

    ]);

}
public function actualizarProducto($datos){

    $sql = "CALL sp_actualizar_producto(
                ?,?,?,?,?
            )";

    $query = $this->conexion->prepare($sql);

    return $query->execute([

        $datos['idProducto'],
        $datos['nombre'],
        $datos['descripcion'],
        $datos['precio'],
        $datos['stock']

    ]);

}
public function eliminarProducto($id){

    $sql = "CALL sp_eliminar_producto(?)";

    $query = $this->conexion->prepare($sql);

    return $query->execute([$id]);

}

public function responderComentario(
    $idComentario,
    $respuesta
){

    $db =
    MongoConnection::conectar();

    $db->comentarios
    ->updateOne(

        [
            '_id' =>
            new MongoDB\BSON\ObjectId(
                $idComentario
            )
        ],

        [
            '$set' => [

                'respuestaAdmin' =>
                $respuesta,

                'fechaRespuesta' =>
                new MongoDB\BSON\UTCDateTime()

            ]
        ]

    );

}
public function obtenerComentario(
    $idComentario
){

    $db =
    MongoConnection::conectar();

    return $db->comentarios
    ->findOne([

        '_id' =>
        new MongoDB\BSON\ObjectId(
            $idComentario
        )

    ]);

}
public function darLike(
    $idComentario,
    $idUsuario
){

    $db =
    MongoConnection::conectar();

    $comentario =
    $db->comentarios->findOne([

        '_id' =>
        new MongoDB\BSON\ObjectId(
            $idComentario
        )

    ]);

    $usuariosLike =
    $comentario['usuariosLike']
    ?? [];

    if(
        $usuariosLike instanceof
        MongoDB\Model\BSONArray
    ){

        $usuariosLike =
        $usuariosLike->getArrayCopy();

    }

    if(
        !in_array(
            (int)$idUsuario,
            $usuariosLike
        )
    ){

        $db->comentarios->updateOne(

            [
                '_id' =>
                new MongoDB\BSON\ObjectId(
                    $idComentario
                )
            ],

            [

                '$inc' => [
                    'likes' => 1
                ],

                '$push' => [

                    'usuariosLike' =>
                    (int)$idUsuario

                ]

            ]

        );

    }

}

}
