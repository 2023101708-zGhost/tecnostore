<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Tienda PC</title>

    <link rel="stylesheet" href="assets/css/home.css">

    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>
<?php if(isset($_SESSION['compraExitosa'])): ?>

    <div class="alerta-exitosa" id="alertaExitosa">

        <div class="alerta-contenido">

            <div class="check-icon">

                ✓

            </div>

            <p>

                <?= $_SESSION['compraExitosa'] ?>

            </p>

        </div>

    </div>

    <?php unset($_SESSION['compraExitosa']); ?>

<?php endif; ?>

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

            <<?php foreach((array)$notificaciones as $notificacion): ?>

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

<!-- HOME -->

<main class="contenedor-home">

    <?php foreach($categorias as $categoria): ?>

        <section class="categoria-section categoria-bloque">

            <h2>

                <?= $categoria['nombreCategoria'] ?>

            </h2>

            <div class="productos-grid">

                <?php foreach($productos as $producto): ?>

                    <?php if($producto['nombreCategoria'] == $categoria['nombreCategoria']): ?>

                        <div 
                        class="producto-card"
                        data-nombre="<?= strtolower($producto['nombreProducto']) ?>">

    <a href="index.php?url=detalleProducto&id=<?= $producto['idProducto'] ?>">

        <div class="producto-imagen">

            <img
            src="assets/img/productos/<?= $producto['imagen'] ?>"
            alt="">

        </div>

        <div class="producto-info">
        <?php

$promedio = round($producto['promedio'] ?? 0);

for($i=1; $i<=5; $i++):

?>

    <i class="fa fa-star <?= $i <= $promedio ? 'activa' : '' ?>"></i>

<?php endfor; ?>

<span class="rating-num">

    <?= number_format($producto['promedio'] ?? 0,1) ?>

</span>
            <h3>

                <?= $producto['nombreProducto'] ?>

            </h3>

            <p class="precio">

                S/ <?= number_format($producto['precio'],2) ?>

            </p>

        </div>

    </a>

</div>

                    <?php endif; ?>

                <?php endforeach; ?>

            </div>

        </section>

    <?php endforeach; ?>

</main>

<script>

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

const sidebar = document.getElementById('sidebar');
const overlay = document.getElementById('overlay');

document.getElementById('abrirSidebar')
.addEventListener('click', () => {

    sidebar.classList.add('active');
    overlay.classList.add('active');

});

document.getElementById('cerrarSidebar')
.addEventListener('click', () => {

    sidebar.classList.remove('active');
    overlay.classList.remove('active');

});

overlay.addEventListener('click', () => {

    sidebar.classList.remove('active');
    overlay.classList.remove('active');

});
const buscador = document.getElementById('buscador');

const categorias =
document.querySelectorAll('.categoria-bloque');

buscador.addEventListener('keyup', () => {

    const texto =
    buscador.value.toLowerCase();

    categorias.forEach(categoria => {

        const productos =
        categoria.querySelectorAll('.producto-card');

        let productosVisibles = 0;

        productos.forEach(producto => {

            const nombre =
            producto.dataset.nombre;

            if(nombre.includes(texto)){

                producto.style.display = 'block';

                productosVisibles++;

            } else {

                producto.style.display = 'none';

            }

        });

        if(productosVisibles > 0){

            categoria.style.display = 'block';

        } else {

            categoria.style.display = 'none';

        }

    });

});
</script>

</body>
</html>
