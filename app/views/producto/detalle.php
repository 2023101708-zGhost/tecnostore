<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title><?= $producto['nombreProducto'] ?></title>

    <link rel="stylesheet" href="assets/css/detalle.css">

    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>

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

<main class="detalle-container">

    <div class="detalle-img">

        <img
        src="assets/img/productos/<?= $producto['imagen'] ?>"
        alt="">

    </div>

    <div class="detalle-info">

        <div class="card-info">

            <?php

$rating = round($promedio['promedio'] ?? 0);

?>

<div class="rating-box">

    <?php for($i=1; $i<=5; $i++): ?>

        <?= ($i <= $rating) ? '⭐' : '☆' ?>

    <?php endfor; ?>

    <span>

        <?= $promedio['promedio'] ?? 0 ?>/5

    </span>

</div>
            
            <h1>
                <?= $producto['nombreProducto'] ?>
            </h1>

            <p class="descripcion">

                <?= $producto['descripcion'] ?>

            </p>

            <h2 class="precio">

                S/ <?= $producto['precio'] ?>

            </h2>

            <p>

                <strong>Stock:</strong>
                <?= $producto['stock'] ?>

            </p>

            <p>

                <strong>Marca:</strong>
                <?= $producto['nombreMarca'] ?>

            </p>

            <p>

                <strong>Garantía:</strong>
                <?= $producto['garantia'] ?>

            </p>

        </div>

        <form
        action="index.php?url=agregarCarrito"
        method="POST">

            <input type="hidden" name="idProducto" value="<?= $producto['idProducto'] ?>">
            
            <?php if($producto['stock'] > 0): ?>

<button type="submit" class="btn-carrito">

    Agregar al carrito

</button>

<?php else: ?>

<button
type="button"
class="btn-agotado"
disabled>

    Producto agotado

</button>

<?php endif; ?>

        </form>
        <?php if($compra['total'] > 0): ?>

<div class="comentar-box">

    <h3>

        Califica este producto

    </h3>

    <form
    action="index.php?url=comentarProducto"
    method="POST">

        <input
        type="hidden"
        name="idProducto"
        value="<?= $producto['idProducto'] ?>">

        <select
        name="calificacion"
        required>

            <option value="">
                Seleccione
            </option>

            <option value="5">★★★★★</option>
            <option value="4">★★★★</option>
            <option value="3">★★★</option>
            <option value="2">★★</option>
            <option value="1">★</option>

        </select>

        <textarea
        name="comentario"
        required
        placeholder="Escribe tu opinión">
        </textarea>

        <button
        type="submit"
        class="btn-comentario">

            Publicar comentario

        </button>

    </form>

</div>

<?php endif; ?>

    </div>

</main>
<section class="comentarios-section">

    <h2>

        Comentarios

        (<?= count($comentarios) ?>)

    </h2>

    <?php if(empty($comentarios)): ?>

        <p>

            Aún no hay comentarios.

        </p>

    <?php endif; ?>

      <?php foreach($comentarios as $comentario): ?>
  
  <div class="comentario-card">
  
      <h4>
  
          <?= $comentario['nombres'] ?>
          <?= $comentario['apellidos'] ?>
  
      </h4>
  
      <p class="estrellas">
  
          <?= str_repeat("⭐", $comentario['calificacion']) ?>
  
      </p>
  
      <p>
  
          <?= htmlspecialchars( $comentario['comentario'] ) ?>
  
      </p>
  
      <span class="fecha">
  
          <?= date(
              'd/m/Y H:i',
              strtotime(
                  $comentario['fechaComentario']
              )
          ) ?>
  
      </span>
      <form
        action="index.php?url=likeComentario"
        method="POST">

        <input
        type="hidden"
        name="idComentario"
        value="<?= (string)$comentario['_id'] ?>">
    
        <input
        type="hidden"
        name="idProducto"
        value="<?= $producto['idProducto'] ?>">
    
        <button
        type="submit"
        class="btn-like">
    
            ❤️
            <?= $comentario['likes'] ?? 0 ?>
    
        </button>
    
        </form>
      <?php if(!empty($comentario['respuestaAdmin'])): ?>
  
          <div class="respuesta-admin">
  
              <strong>
  
                  Respuesta del administrador
  
              </strong>
  
              <p>
  
                  <?= htmlspecialchars($comentario['respuestaAdmin']) ?>
  
              </p>
  
          </div>
  
      <?php endif; ?>

    <?php if(
        $_SESSION['rol'] == 'Administrador'
    ): ?>

    <form
    action="index.php?url=responderComentario"
    method="POST"
    class="form-respuesta">

        <input
        type="hidden"
        name="idComentario"
        value="<?= $comentario['_id'] ?>">

        <input
        type="hidden"
        name="idProducto"
        value="<?= $producto['idProducto'] ?>">

        <textarea
        name="respuesta"
        placeholder="Responder comentario..."
        required></textarea>

        <button type="submit">

            Responder

        </button>

    </form>

    <?php endif; ?>

</div>

<?php endforeach; ?>

</section>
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

</script>
</body>
</html>

