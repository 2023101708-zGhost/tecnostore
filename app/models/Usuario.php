<?php

require_once __DIR__ . '/../../config/database.php';

class Usuario {

    private $conexion;

    public function __construct(){

        $db = new Database();
        $this->conexion = $db->conectar();

    }

    public function login($email){

    $sql = "SELECT
                u.*,
                r.nombreRol
            FROM usuarios u
            INNER JOIN roles r
                ON u.idRol = r.idRol
            WHERE u.email = ?";

    $query = $this->conexion->prepare($sql);

    $query->execute([$email]);

    return $query->fetch(PDO::FETCH_ASSOC);

    }

    public function registrar($datos){

        $sql = "CALL sp_registrar_usuario(?,?,?,?,?,?)";

        $query = $this->conexion->prepare($sql);

        return $query->execute([
            $datos['nombres'],
            $datos['apellidos'],
            $datos['email'],
            $datos['clave'],
            $datos['telefono'],
            $datos['direccion']
        ]);

    }

}
