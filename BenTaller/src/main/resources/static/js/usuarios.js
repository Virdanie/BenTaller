// Botón borrar usuarios
$(document).on('click', '.boton-borrar-usuario', function () {
    const idUsuario = $(this).attr("data-id");
    const fila = $(this).closest("tr");

    if (confirm("Estás seguro de que quieres eliminar este usuario?")) {
        $.post("/usuarios/borrar", { idUsuario: idUsuario }, function (res) {
            if (res === "OK") {
                fila.fadeOut(200, function () { $(this).remove(); });
            } else if (res === "ERROR_PROPIO_USUARIO") {
                alert("No puedes eliminarte a tí mismo!");
            } else {
                alert("Error al intentar eliminar usuario. Algo salió mal :(");
            }
        });
    }
});