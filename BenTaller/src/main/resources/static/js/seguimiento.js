// Uso del menú seguimiento
$(document).on('click', '.fila-vehiculo', function () {
    const idVehiculo = $(this).data("id");
    const matricula = $(this).find("td:first").text();
    const modelo = $(this).find("td:nth-child(2)").text();

    $("#vehiculo-seleccionado").val(idVehiculo);
    $("#titulo-seguimiento-vehiculo").text("Historial: " + matricula + " " + modelo);

    cargarEntradasSeguimiento(idVehiculo); // Esta función está declarada justo abajo

    $("#tabla-seguimiento").hide();
    $("#entrada-seguimiento").fadeIn();

});


// borrar vehículo
$(document).on('click', '.boton-borrar-vehiculo', function (e) {
    // para que al clicar en el botón, no active el click de la fila (tr)
    e.stopPropagation();

    const idVehiculo = $(this).attr('data-id');
    const fila = $(this).closest('tr');

    if (confirm("¿Estás seguro de que deseas eliminar este vehículo y todo su historial?")) {

        $.post("/vehiculos/borrar-vehiculo", { idVehiculo: idVehiculo }, function (res) {
            if (res === "OK") {
                fila.fadeOut(200, function () { $(this).remove(); });
                alert("Vehículo eliminado correctamente!");

            } else {
                alert("Error al intentar eliminar el vehículo. Algo salió mal :(");

            }
        });
    }
});



// Cargar entradas de cada vehículo
function cargarEntradasSeguimiento(idVehiculo) {
    $.get("/vehiculos/obtener-entradas", { idVehiculo: idVehiculo }, function (lista) {
        let html = "";
        let isAdmin = $("#es-admin").val() === "true";

        if (lista.length === 0) {
            html = "<p>No hay entradas para este vehículo</p>";
        } else {
            lista.forEach(function (e) {
                let fecha = new Date(e.fecha).toLocaleString();

                let claseAdmin = (e.usuario && e.usuario.rol === "ADMIN") ? "nota-admin" : "";
                let botonBorrar = isAdmin ? `<button class="boton-borrar-seguimiento" data-id="${e.idSeguimiento}">Borrar</button>` : "";

                html += `
                    <div class="nota-lista ${claseAdmin}">
                        <strong>${e.entrada}</strong> <small>(${fecha})</small>
                        <p>${e.texto}</p>
                        ${botonBorrar}
                        <hr>
                    </div>`;
            });
        }
        $("#lista-entradas-seguimiento").html(html);
    });
}


// Guardar nueva entrada
$(document).on('click', '.boton-guardar-seguimiento', function () {
    const idVehiculo = $("#vehiculo-seleccionado").val();
    const entrada = $("#titulo-seguimiento").val();
    const texto = $("#texto-seguimiento").val();

    if (!entrada || !texto) {
        alert("Es obligatorio rellenar la entrada y la descripción!");
        return;
    }

    $.post("/vehiculos/guardar-entrada", {
        idVehiculo: idVehiculo,
        entrada: entrada,
        texto: texto
    }, function (res) {
        if (res === "OK") {
            // Limpiar
            $('#titulo-seguimiento').val('');
            $('#texto-seguimiento').val('');
            cargarEntradasSeguimiento(idVehiculo);
        } else {
            alert("Error al cargar la entrada");
        }
    });
});


// Borrar entradas seguimiento
$(document).on('click', '.boton-borrar-seguimiento', function () {
    let idSeguimiento = $(this).data("id");
    let cajaNota = $(this).closest(".nota-lista");

    if (confirm("Seguro que quieres borrar esta entrada?")) {
        $.post("/vehiculos/borrar-entrada", { idSeguimiento: idSeguimiento }, function (res) {
            if (res === "OK") {
                cajaNota.fadeOut(200, function () {
                    $(this).remove();
                });
            } else {
                alert("Error al borrar la entrada");
            }
        });
    }
});
