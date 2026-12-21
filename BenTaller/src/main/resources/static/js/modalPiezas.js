$(document).ready(function () {

    // click botón piezas
    $(document).on('click', '#boton-piezas', function () {
        $("#modalPiezas").css("display", "flex");
        $("#matriculaInput").val("").focus();
    });

    // Botón filtrar
    $(document).on('click', '#boton-filtrar', function () {

        let matricula = $('#matriculaInput').val().trim();
        if (matricula !== "") {
            cargarPiezas(matricula);
        } else {
            alert("Por favor, introduce una matrícula");
        }
    });

    // Botón no filtrar
    $(document).on('click', '#boton-continuar', function () {
        limpiarFiltro(); // Para que haga la carga de piezas sin que filtre, usamos null
    })


    //botón cancelar
    $(document).on('click', '#boton-cancelar', function () {
        $('#modalPiezas').hide();
        $('#matriculaInput').val(''); //limpiar el input
    });


    function cargarPiezas(matricula) {
        let valor = matricula ? { matricula: matricula } : {}

        $.get("/buscar-piezas", valor, function (html, status, xhr) {

            // comprobar si la matrícula existe
            let existe = xhr.getResponseHeader("Matricula-existe");

            if (existe === "false") {
                alert("La matrícula " + matricula + " no tiene piezas registradas, o no se encuentra en la base de datos!");
                $('#matriculaInput').val('');
                return;
            }

            $("#contenido").html(html);
            $("#contenedor-menu-listado").show();
            $("#modalPiezas").hide();
            $('#matriculaInput').val(''); //limpiar el input



            if (matricula) { // Necesario el if, en caso de que no haya matricula. Se rompería el toUpperCase
                $("#descripcion").html(`
                <span id="texto-descripcion">Filtrando piezas para <strong>${matricula.toUpperCase()}</strong></span>
                <button id="boton-limpiar-filtro" class="boton-limpiar-filtro">Quitar filtro</button>
                `);
            } else {
                $("#descripcion").html(`
                    <span id="texto-descripcion">Catálogo General de Piezas</span>`);
            }

        }).fail(function () {
            alert("Error al cargar el listado de piezas!");
        });
    }

    function limpiarFiltro() {
        $.get("/limpiar-filtro-matricula", function () {
            cargarPiezas(null);
        });
    }

    $(document).on('click', '#boton-limpiar-filtro', function () {
        limpiarFiltro();
    })
});