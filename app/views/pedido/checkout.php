<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Checkout</title>

    <link rel="stylesheet" href="assets/css/checkout.css">
    <link rel="stylesheet"
     href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    

</head>

<body>

<header class="header">

    <a href="index.php?url=home" class="logo">

        TecnoStore

    </a>

</header>

<main class="checkout-container">

    <div class="checkout-card">

        <h1>Finalizar Compra</h1>

        <form
        action="index.php?url=finalizarCompra"
        method="POST">

            <label>Método de Pago</label>

            <select name="metodoPago" required>

                <option value="">
                    Seleccione
                </option>

                <option value="Yape">
                    Yape
                </option>

                <option value="Plin">
                    Plin
                </option>

                <option value="Tarjeta">
                    Tarjeta
                </option>

            </select>

            <label>

                Dirección actual

            </label>

            <input
            type="text"
            value="<?= $direccion['direccion'] ?>"
            readonly
            class="direccion-input">

            <label>

                ¿Confirmar dirección?

            </label>

            <div class="radio-group">

                <label>

                    <input
                    type="radio"
                    name="confirmarDireccion"
                    value="si"
                    checked>

                    Sí

                </label>

                <label>

                    <input
                    type="radio"
                    name="confirmarDireccion"
                    value="no">

                    No

                </label>

            </div>

            <div id="nuevaDireccionBox">

                <label>

                    Nueva dirección

                </label>

                <input
                type="text"
                name="nuevaDireccion"
                placeholder="Ingrese nueva dirección">

            </div>

            <button type="submit">

                Finalizar Compra

            </button>

        </form>

    </div>

</main>

<script>

const radios = document.querySelectorAll(
'input[name="confirmarDireccion"]'
);

const box = document.getElementById(
'nuevaDireccionBox'
);

box.style.display = 'none';
const nuevaDireccion =
document.querySelector(
'input[name="nuevaDireccion"]'
);

radios.forEach(radio => {

    radio.addEventListener('change', () => {
if(radio.value === 'no' && radio.checked){

    box.style.display = 'block';

    nuevaDireccion.required = true;

}else{

    box.style.display = 'none';

    nuevaDireccion.required = false;

}

    });

});

</script>

</body>
</html>
