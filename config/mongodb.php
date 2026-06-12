<?php

require_once __DIR__ .
'/../vendor/autoload.php';

use MongoDB\Client;

class MongoConexion{

    public static function conectar(){

        return new Client(
            "mongodb://IP_SERVIDOR_BD:27017"
        );

    }

}