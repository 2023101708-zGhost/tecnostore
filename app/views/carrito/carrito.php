<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Carrito</title>

    <link rel="stylesheet" href="assets/css/carrito.css">

    <link
        rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
    >
</head>

<body>

    <header class="header">
        <a href="index.php?url=home" class="logo">
            TecnoStore
        </a>
    </header>

    <main class="carrito-container">

        <h1>Mi carrito</h1>

        <table>
            <thead>
                <tr>
                    <th>Producto</th>
                    <th>Marca</th>
                    <th>Precio</th>
                    <th>Cantidad</th>
                    <th>Subtotal</th>
                    <th></th>
                </tr>
            </thead>

            <tbody>
<?php if(empty($productos)): ?>

<tr>

    <td colspan="6" class="carrito-vacio">

        <i class="fa fa-cart-shopping"></i>

        <p>

            No hay productos registrados en el carrito.

        </p>

        <span>

            Compra para continuar!

        </span>

    </td>

</tr>

<?php else: ?>

<?php foreach($productos as $index => $producto): ?>

<tr>

    <td>

        <?= $producto['nombreProducto'] ?>

    </td>

    <td>

        <?= $producto['nombreMarca'] ?>

    </td>

    <td>

        S/ <?= $producto['precio'] ?>

    </td>

    <td>

        <div class="cantidad-box">

            <span>

                <?= $producto['cantidad'] ?>

            </span>

            <a
            href="index.php?url=aumentarCantidad&index=<?= $index ?>"
            class="btn-mas">

                +

            </a>

        </div>

    </td>

    <td>

        S/ <?= $producto['subtotal'] ?>

    </td>

    <td>

        <a
        href="index.php?url=eliminarCarrito&index=<?= $index ?>"
        class="btn-delete">

            <i class="fa fa-trash"></i>

        </a>

    </td>

</tr>

<?php endforeach; ?>

<?php endif; ?>

            </tbody>
        </table>
<?php if(!empty($productos)): ?>

<div class="acciones-carrito">

    <a href="index.php?url=home" class="btn-carrito">

        Seguir comprando

    </a>

    <a href="index.php?url=checkout" class="btn-carrito">

        Continuar compra

    </a>

</div>

<?php endif; ?>

    </main>

</body>
</html>