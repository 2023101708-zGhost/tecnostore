<!DOCTYPE html>
<html lang="es">

<head>

<meta charset="UTF-8">

<title>CRUD Categorías</title>

<link rel="stylesheet" href="assets/css/admin.css">

</head>

<body>
<!-- OVERLAY -->

<div class="overlay" id="overlay"></div>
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

<div class="notificacion-box">

    <i class="fa fa-bell"></i>

    <?php if($totalNotificaciones['total'] > 0): ?>

    <span class="contador-noti">

        <?= $totalNotificaciones['total'] ?>

    </span>

    <?php endif; ?>

</div>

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

            Categorías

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

            Cerrar sesión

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

<div class="admin-container">

    <!-- TABLA -->

    <div class="card">

        <h2>Categorías Registradas</h2>

        <table>

            <tr>

                <th>ID</th>
                <th>Nombre</th>
                <th>Descripción</th>
                <th>Acción</th>

            </tr>

            <?php foreach($categorias as $categoria): ?>

            <tr
            onclick="cargarCategoria(
                '<?= $categoria['idCategoria'] ?>',
                '<?= htmlspecialchars($categoria['nombreCategoria']) ?>',
                '<?= htmlspecialchars($categoria['descripcion']) ?>'
            )">

                <td><?= $categoria['idCategoria'] ?></td>

                <td><?= $categoria['nombreCategoria'] ?></td>

                <td><?= $categoria['descripcion'] ?></td>

                <td>

                    <a
                    class="btn-eliminar"
                    href="index.php?url=eliminarCategoria&id=<?= $categoria['idCategoria'] ?>"
                    onclick="return confirm('¿Eliminar categoría?')">

                        Eliminar

                    </a>

                </td>

            </tr>

            <?php endforeach; ?>

        </table>

    </div>

    <!-- FORM -->

    <div class="card">

        <h2>Formulario</h2>

        <form
        action="index.php?url=guardarCategoria"
        method="POST">

            <input
            type="hidden"
            name="idCategoria"
            id="idCategoria">

            <input
            type="text"
            name="nombre"
            id="nombreCategoria"
            placeholder="Nombre categoría"
            required>

            <textarea
            name="descripcion"
            id="descripcionCategoria"
            placeholder="Descripción">
            </textarea>

            <div class="btn-group">

                <button
                type="submit"
                name="accion"
                value="agregar"
                class="btn btn-agregar">

                    Agregar

                </button>

                <button
                type="submit"
                name="accion"
                value="actualizar"
                class="btn btn-actualizar">

                    Actualizar

                </button>

            </div>

        </form>

    </div>

</div>

<script>

function cargarCategoria(
    id,
    nombre,
    descripcion
){

    document.getElementById('idCategoria').value = id;

    document.getElementById('nombreCategoria').value = nombre;

    document.getElementById('descripcionCategoria').value =
    descripcion;
    
    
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
}
</script>
</body>

</html>
