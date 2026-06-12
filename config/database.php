<?php

class Database {

    private $host = "172.31.41.70";
    private $dbname = "bdTiendaComputadoras";
    private $username = "adminTec";
    private $password = "TEC";

    public function conectar() {

        try {

            $conexion = new PDO(
                "mysql:host={$this->host};dbname={$this->dbname}",
                $this->username,
                $this->password
            );

            $conexion->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

            return $conexion;

        } catch(PDOException $e) {

            die("Error de conexión: " . $e->getMessage());

        }

    }

}

?>
