// Clic en cada manual
$(document).on('click', '.item-manual', function () {
    let id = $(this).data("id");
    let archivo = $(this).data("archivo");
    let tituloManual = $(this).text().trim();

    // Actualizar cabecera
    $("#descripcion").html(`
        <span id="texto-descripcion"><strong>${tituloManual}</strong></span>
        `);

    // Guardar Id en el input oculto
    $("#id-manual-seleccionado").val(id);

    // Mostrar manual
    if (archivo) {
        let ruta = "/manuales/" + archivo;

        // Ocultar lista y anotaciones por defecto
        $(".contenido-manuales").hide();
        $("#visor-pdf embed").attr("src", ruta);

        // Botón volver atrás y visor pdf
        $("#visor-pdf").show();
        $("#contenido-anotaciones").show();

        // Cargar anotaciones existentes
        $.get("/obtener-anotaciones", { idManual: id }, function (respuesta) {
            let listaAnotaciones = $("#lista-anotaciones");
            let isAdmin = $("#es-admin").val() === "true"; // recoge valor de es-admin, guarda sólo si es true
            listaAnotaciones.empty(); // limpieza de lista-anotaciones, para quitar el mensaje predetetrminado

            let notas = respuesta.notas;

            if (notas && notas.length > 0) {
                notas.forEach(function (n) {

                    let fechaFormateada = n.fecha ? new Date(n.fecha).toLocaleString() : "Sin fecha";
                    let autor = n.usuario ? n.usuario.nombre : "Anónimo"; // Realmente los usuarios se "desactivan" al borrarlos, no se pierden. "Anónimo" no se ve nunca, se conserva como red de seguridad

                    let botonBorrar = isAdmin ? `<button id="boton-borrar-nota" class="boton-borrar-nota" data-id="${n.idAnotaciones}">Borrar</button>` : "";

                    listaAnotaciones.append(`
                    <div class="nota-lista">
                        <strong>${autor}</strong>
                        <p>${fechaFormateada}</p>
                        <p>${n.texto}</p>
                        <p>${botonBorrar}</p>
                    </div>
                    `);



                });
            } else {
                listaAnotaciones.html("<p>No hay anotaciones para este manual</p>");
            }
        }, "json");

    } else {
        console.error("No se ha encontrado el nombre del archivo para este manual");
    }

});


// Uso de anotaciones
$(document).on('click', '.boton-guardar-anotaciones', function () {
    let nota = $("#texto-anotaciones").val();
    let idManual = $("#id-manual-seleccionado").val(); // Recuperanado el id que guardamos en el input oculto
    let autor = $("#nombre-usuario").val();
    let isAdmin = $("#es-admin").val() === "true";

    console.log("Intentando guardar:", nota, "para manual:", idManual); // Test en consola

    if (nota.trim() !== "") {
        $.post("/guardar-anotacion", { idManual: idManual, texto: nota }, function (res) {
            if (res && res.idAnotaciones) {

                // Añadir las notas a la lista
                let fecha = new Date().toLocaleString();

                let botonBorrar = isAdmin ? `<button id="boton-borrar-nota" class="boton-borrar-nota" data-id="${res.idAnotaciones}">Borrar</button>` : "";

                let nuevaNota = `
                <div class="nota-lista">
                    <strong>${autor}</strong>
                    <p><small>${fecha}</small></p>
                    <p>${nota}</p>
                    <p>${botonBorrar}</p>
                </div>
                `;
                $('#lista-anotaciones').prepend(nuevaNota);
                $('#texto-anotaciones').val("");

                // Si ya hay comentarios, quitar esta línea
                $('#lista-anotaciones p:contains("No hay anotaciones")').remove();
            }
        }, "json");
    }
});


// Botón de borrar notas
$(document).on('click', '.boton-borrar-nota', function () {
    let idNota = $(this).data("id");
    let nota = $(this).closest(".nota-lista");

    if (confirm("Seguro que quieres borrar esta anotación?")) {
        $.post("/borrar-anotacion", { idAnotaciones: idNota }, function (res) {
            if (res === "OK") {
                nota.fadeOut(300, function () { $(this).remove(); });
            }
        });
    }
});


// Uso del botón volver atrás manuales
$(document).on('click', '#boton-cerrar-pdf', function () {
    $("#visor-pdf").hide();
    $("#visor-pdf embed").attr("src", "");
    $("#contenido-anotaciones").hide();
    $(".contenido-manuales").fadeIn();
    $("#descripcion").html("");

    // Limpiar anotaciones
    $("#texto-anotaciones").val("");
    $("#lista-anotaciones").html("<p>No hay anotaciones para este manual</p>");
});