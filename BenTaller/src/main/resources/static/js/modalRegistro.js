$(document).ready(function () {

    // Abrir modal
    $(document).on('click', '#nueva-cuenta, #boton-usuario-nuevo', function () {
        $("#modalRegistro").show().css("display", "flex");
    });

    $(document).on('click', '.boton-cancelar', function (e) {
        e.preventDefault();
        $("#modalRegistro").hide();
    });

    // Manejo del envío del formulario
    $(document).on('submit', '#modalRegistro form', function (e) {

        // comprobamos si es admin o no, desde el valor de login.html
        const esAdmin = $("#es-admin").val() === "true";

        // Si es admin, recargamos página. Si no, redirigimos

        const $form = $(this);
        const datos = $form.serialize();
        e.preventDefault();

        $.post("/crear-usuario", datos, function (res) {
            if (res === "OK") {
                alert("Usuario creado correctamente!");
                $("#modalRegistro").hide();
                $form[0].reset();

                if (esAdmin) {
                    cargarUsuarios();

                }
            } else if (res === "DUPLICADO") {
                alert("Este usuario ya existe!");

            } else {
                alert("Error al crear usuario. Algo salió mal :(");

            }
        });
    });

});