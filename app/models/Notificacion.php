<?php

require_once __DIR__ .
'/../../config/MongoConnection.php';

class Notificacion {

    private $coleccion;

    public function __construct(){

        $db =
        MongoConnection::conectar();

        $this->coleccion =
        $db->notificaciones;

    }

    public function registrar($mensaje){

        $this->coleccion->insertOne([

            'mensaje' => $mensaje,
            'leido' => false,
            'fecha' => new MongoDB\BSON\UTCDateTime()

        ]);

    }

    public function listar(){

        return $this->coleccion
        ->find(
            [],
            [
                'sort' => ['fecha' => -1]
            ]
        )
        ->toArray();

    }

    public function totalPendientes(){

        return [

            'total' =>
            $this->coleccion
            ->countDocuments([
                'leido' => false
            ])

        ];

    }

    public function marcarLeidas(){

        $this->coleccion
        ->updateMany(
            ['leido' => false],
            [
                '$set' => [
                    'leido' => true
                ]
            ]
        );

    }

}