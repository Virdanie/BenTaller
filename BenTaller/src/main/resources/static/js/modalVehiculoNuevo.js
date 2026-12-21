$(document).on('click', '#boton-vehiculo-nuevo', function () {
    $("#modalVehiculoNuevo").show().css("display", "flex");
});

// para poder reutilizar la clase boton-cerrar, especificamos el id en el que se encuentra
$(document).on('click', '#modalVehiculoNuevo .boton-cancelar', function () {
    $("#modalVehiculoNuevo").hide();
});


// Guardar vehículo nuevo
$(document).on('submit', '#form-vehiculo-nuevo', function (e) {
    e.preventDefault();

    // Serializar datos del vehículo para añadirlos a la bbdd
    const $form = $(this);
    const datos = $form.serialize();

    $.post("/vehiculos/guardar-vehiculo", datos, function (res) {
        if (res === "OK") {
            alert("Vehículo registrado correctamente!");
            $("#modalVehiculoNuevo").hide();
            $form[0].reset();
            cargarSeguimiento();

        } else if (res === "DUPLICADO") {
            alert("Error: Esta matrícula ya existe!");

        } else {
            alert("Error, algo salió mal :(");

        }
    });
});
