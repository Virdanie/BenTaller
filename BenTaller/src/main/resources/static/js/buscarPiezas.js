$(document).ready(function () {

    $(document).on('click', '#menu-listado li', function () {
        let piezaSeleccionada = $(this).text();

        // Llamada AJAX al servidor
        $.get("/buscar-piezas", { nombre: piezaSeleccionada }, function (fragmentoHTML) {
            // Se sustituye el menú de acordeón por la tabla recibida
            $('#contenido').html(fragmentoHTML);
        });
    });

});