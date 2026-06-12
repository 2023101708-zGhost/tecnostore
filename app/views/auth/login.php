<!DOCTYPE html>
<html lang="es">
<head>

    <meta charset="UTF-8">
    <title>Login</title>

    <link rel="stylesheet" href="assets/css/login.css">

</head>
<body>
<?php if(isset($_SESSION['errorLogin'])): ?>

<div class="alerta-error" id="alertaError">

    <div class="alerta-box">

        <button class="cerrar-alerta" id="cerrarAlerta">

            ×

        </button>

        <div class="icono-error">

            !

        </div>

        <p>

            <?= $_SESSION['errorLogin'] ?>

        </p>

    </div>

</div>

<?php unset($_SESSION['errorLogin']); ?>

<?php endif; ?>
<div class="login-container">

    <div class="login-box">

        <h1>Login</h1>
        <?php if(isset($_SESSION['errorLogin'])): ?>

    <div class="error-message">

        <?= $_SESSION['errorLogin'] ?>

    </div>

    <?php unset($_SESSION['errorLogin']); ?>

<?php endif; ?>
        <form action="index.php?url=auth" method="POST">

            <input type="email" name="email" placeholder="Correo" required>

            <input type="password" name="clave" placeholder="Contraseña" required>

            <button type="submit">Iniciar Sesión</button>

        </form>

        <p>
            ¿No tienes cuenta?
            <a href="index.php?url=register">Registrarse</a>
        </p>

    </div>

</div>
<script>

const cerrarAlerta =
document.getElementById('cerrarAlerta');

if(cerrarAlerta){

    cerrarAlerta.addEventListener('click', () => {

        document.getElementById('alertaError')
        .style.display = 'none';

    });

}

</script>
</body>
</html>
