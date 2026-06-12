<?php

use MongoDB\Client;

class MongoConnection {

    private static $db = null;

    public static function conectar(){

        if(self::$db == null){

            $client = new Client(
                "mongodb://172.31.41.70:27017"
            );

            self::$db =
            $client->selectDatabase(
                'tecnostore'
            );

        }

        return self::$db;

    }

}