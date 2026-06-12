<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Tienda PC</title>

    <link rel="stylesheet" href="assets/css/categoria.css">

    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>
<!-- SIDEBAR -->

<div class="sidebar" id="sidebar">

    <div class="sidebar-header">

        <h2>Categorías</h2>

        <button id="cerrarSidebar">
            <i class="fa fa-times"></i>
        </button>

    </div>

    <div class="sidebar-categorias">

        <?php foreach($categorias as $categoria): ?>

            <a href="index.php?url=categoria&id=<?= $categoria['idCategoria'] ?>">

                <?= $categoria['nombreCategoria'] ?>

            </a>

        <?php endforeach; ?>

    </div>

</div>

<!-- OVERLAY -->

<div class="overlay" id="overlay"></div>

<!-- HEADER -->

<header class="header">

    <div class="header-left">

        <button class="menu-btn" id="abrirSidebar">

            <i class="fa fa-bars"></i>

        </button>

        <a href="index.php?url=home" class="logo">


            TecnoStore

        </a>

    </div>

    <div class="header-center">

        <input type="text" id="buscador" placeholder="Buscar productos...">

    </div>

    <div class="header-right">

<?php if($_SESSION['rol'] == 'Administrador'): ?>

    <!-- NOTIFICACIONES -->
    <div class="dropdown-container">

        <div class="notificacion-box dropdown-toggle">

            <i class="fa fa-bell"></i>

            <?php if($totalNotificaciones['total'] > 0): ?>

                <span class="contador-noti">

                    <?= $totalNotificaciones['total'] ?>

                </span>

            <?php endif; ?>

        </div>

        <div class="dropdown-menu usuario-menu">

            <a href="index.php?url=leerNotificaciones">

                <i class="fa fa-check"></i>

                Marcar todas como leidas

            </a>

            <?php foreach((array)$notificaciones as $notificacion): ?>

                <a href="#">

                    <?= $notificacion['mensaje'] ?>

                </a>

            <?php endforeach; ?>

        </div>

    </div>

    <!-- PANEL ADMIN -->
    <div class="dropdown-container">

        <button class="usuario-btn dropdown-toggle">

            <span>

                Panel de Control

            </span>

            <i class="fa fa-chevron-down"></i>

        </button>

        <div class="dropdown-menu usuario-menu">

            <a href="index.php?url=adminProductos">

                <i class="fa fa-box"></i>

                Productos

            </a>

            <a href="index.php?url=adminCategorias">

                <i class="fa fa-tags"></i>

                Categorias

            </a>

        </div>

    </div>

<?php endif; ?>

        <!-- USUARIO -->

<div class="dropdown-container usuario-dropdown">

    <button class="usuario-btn dropdown-toggle">

        <div class="usuario-info">

            <span class="saludo">

                Hola,

            </span>

            <span class="nombre-usuario">

                <?= $_SESSION['usuario'] ?>

            </span>

        </div>

        <i class="fa fa-chevron-down"></i>

    </button>

    <div class="dropdown-menu usuario-menu">

        <a href="index.php?url=historialCompras">

            <i class="fa fa-box"></i>

            Historial de compras

        </a>

        <a href="index.php?url=logout">

            <i class="fa fa-right-from-bracket"></i>

            Cerrar sesion

        </a>

    </div>

</div>

        <a href="index.php?url=carrito" class="carrito">

    <i class="fa fa-shopping-cart"></i>

    <span class="contador">

        <?= isset($_SESSION['carrito'])
            ? array_sum(array_column($_SESSION['carrito'],'cantidad'))
            : 0 ?>

    </span>

    </a>

</header>
<div class="contenedor-categoria">

    <aside class="filtros">

        <form method="GET">

    <input
    type="hidden"
    name="url"
    value="categoria">

    <input
    type="hidden"
    name="id"
    value="<?= $_GET['id'] ?>">

    <h3>Marca</h3>

    <?php foreach($marcas as $marca): ?>

        <label>

            <input
            type="radio"
            name="marca"
            value="<?= $marca['idMarca'] ?>"
            <?= isset($_GET['marca']) &&
            $_GET['marca'] == $marca['idMarca']
            ? 'checked'
            : ''
            ?>>
            <?= $marca['nombreMarca'] ?>

        </label>

        <br>

    <?php endforeach; ?>

    <h3>Precio máximo</h3>

    <input
    type="range"
    min="0"
    max="10000"
    step="100"
    name="precio"
    id="precioRange"
    value="<?= $_GET['precio'] ?? 10000 ?>">

    <<span id="valorPrecio">
    S/ <?= $_GET['precio'] ?? 10000 ?>
    </span>
    
    <button type="submit">

        Filtrar

    </button>

</form>

    </aside>

    <section class="productos">

        <?php foreach($productos as $producto): ?>

<div class="producto-card">

    <a href="index.php?url=detalleProducto&id=<?= $producto['idProducto'] ?>">

        <img
        src="assets/img/productos/<?= $producto['imagen'] ?>"
        alt="">

        <h3>

            <?= $producto['nombreProducto'] ?>

        </h3>

        <p>

            S/ <?= number_format(
                $producto['precio'],
                2
            ) ?>

        </p>

    </a>

</div>

<?php endforeach; ?>
    </section>

</div>
<script>

const rango =
document.getElementById('precioRange');

const valor =
document.getElementById('valorPrecio');

valor.innerText = rango.value;

rango.addEventListener('input', () => {

    valor.innerText =
    "S/ " + rango.value;

});
const dropdowns =
document.querySelectorAll('.dropdown-container');

dropdowns.forEach(dropdown => {

    const button =
    dropdown.querySelector('.dropdown-toggle');

    button.addEventListener('click', (e) => {

        e.stopPropagation();

        dropdowns.forEach(item => {

            if(item !== dropdown){

                item.classList.remove('active');

            }

        });

        dropdown.classList.toggle('active');

    });

});

document.addEventListener('click', () => {

    dropdowns.forEach(dropdown => {

        dropdown.classList.remove('active');

    });

});

</script>

</body>
</html>