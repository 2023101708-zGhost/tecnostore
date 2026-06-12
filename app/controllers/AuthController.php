<?php

require_once __DIR__ . '/../models/Usuario.php';

class AuthController {

    public function login(){

        require_once __DIR__ . '/../views/auth/login.php';

    }

    public function register(){

        require_once __DIR__ . '/../views/auth/register.php';

    }

    public function autenticar(){

        if($_SERVER['REQUEST_METHOD'] == 'POST'){

            $email = $_POST['email'];
            $clave = $_POST['clave'];

            $usuarioModel = new Usuario();

            $usuario = $usuarioModel->login($email);

            if($usuario && $clave == $usuario['clave']){

                $_SESSION['usuario'] = $usuario['nombres'];
                $_SESSION['idUsuario'] = $usuario['idUsuario'];
                $_SESSION['direccion'] = $usuario['direccion'];
                $_SESSION['email'] = $usuario['email'];
                $_SESSION['rol'] = $usuario['nombreRol'];
                header("Location: index.php?url=home");

            } else {
            $_SESSION['errorLogin'] =
    "Correo o contraseña incorrectos";

    header("Location: index.php?url=login");
    exit;
            }

        }

    }

    public function guardarUsuario(){

        if($_SERVER['REQUEST_METHOD'] == 'POST'){

            $usuarioModel = new Usuario();

            $datos = [
                'nombres' => $_POST['nombres'],
                'apellidos' => $_POST['apellidos'],
                'email' => $_POST['email'],
                'clave' => $_POST['clave'],
                'telefono' => $_POST['telefono'],
                'direccion' => $_POST['direccion']
            ];

            $usuarioModel->registrar($datos);

            header("Location: index.php?url=login");

        }

    }

    public function logout(){

        session_destroy();

        header("Location: index.php?url=login");

    }

}
