<!DOCTYPE html>
<html lang="es">

<head>

<meta charset="UTF-8">

<title>Historial de Compras</title>

<link rel="stylesheet" href="assets/css/historial.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>

<header class="header">

    <a href="index.php?url=home" class="logo">

        TecnoStore

    </a>

</header>

<main class="historial-container">

    <h1>

        Historial de Compras

    </h1>

    <?php if(empty($compras)): ?>

        <div class="sin-compras">

            <i class="fa fa-box-open"></i>

            <p>

                Aún no tienes compras registradas.

            </p>

        </div>

    <?php else: ?>

        <table>

            <thead>

                <tr>

                    <th>Foto</th>
                    <th>Producto</th>
                    <th>Precio</th>
                    <th>Cantidad</th>
                    <th>Fecha</th>

                </tr>

            </thead>

            <tbody>

                <?php foreach($compras as $compra): ?>

                <tr>

                    <td>

                        <img
                        src="assets/img/productos/<?= $compra['imagen'] ?>"
                        class="foto-producto">

                    </td>

                    <td>

                        <?= $compra['nombreProducto'] ?>

                    </td>

                    <td>

                        S/ <?= number_format($compra['precio'],2) ?>

                    </td>

                    <td>

                        <?= $compra['cantidad'] ?>

                    </td>

                    <td>

                        <?= $compra['fechaPedido'] ?>

                    </td>

                </tr>

                <?php endforeach; ?>

            </tbody>

        </table>

    <?php endif; ?>

</main>

</body>

</html>