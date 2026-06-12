<!DOCTYPE html>
<html lang="es">
<head>

    <meta charset="UTF-8">
    <title>Registro</title>

    <link rel="stylesheet" href="assets/css/login.css">

</head>
<body>

<div class="login-container">

    <div class="login-box">

        <h1>Registro</h1>

        <form action="index.php?url=guardarUsuario" method="POST">

            <input type="text" name="nombres" placeholder="Nombres" required>

            <input type="text" name="apellidos" placeholder="Apellidos" required>

            <input type="email" name="email" placeholder="Correo" required>

            <input type="password" name="clave" placeholder="Contraseña" required>

            <input type="text" name="telefono" placeholder="Teléfono">

            <input type="text" name="direccion" placeholder="Dirección">

            <button type="submit">Registrarse</button>

        </form>

        <p>
            ¿Ya tienes cuenta?
            <a href="index.php?url=login">Iniciar Sesión</a>
        </p>

    </div>

</div>

</body>
</html>
