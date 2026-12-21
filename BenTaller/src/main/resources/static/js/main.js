// Configuración de AJAX en caso de que haya errores de sesión/ruta
$.ajaxSetup({
    
    error: function(xhr) {
        if (xhr.status === 403 || xhr.status === 401) {
            alert("No has iniciado sesión o no tienes permisos para esta acción.");
        } else if (xhr.status === 404) {
            console.error("Ruta no encontrada (404): " + this.url);
        } else {
            console.error("Algo salió mal :'( (" + xhr.status + ") en: " + this.url);
        }
    }
});


// Uso del menú lateral
$(document).on('click', '.item-producto', function() {
    let idProd = $(this).attr('data-id'); 

    let matriculaSesion = $("#descripcion strong").text();
    
    let datos = { idProducto: idProd };
    if(matriculaSesion) {
        datos.matricula = matriculaSesion;
    }

    $.get("/buscar-piezas", datos, function(html) {

        $('#contenido').html(html);
    });
});


// Uso de "Seguimiento vehículos": Aquí se crea una función fuera, porque queremos usarla también cuando el botón "seguimiento" no esté
// (cuando estemos dentro de seguimiento, y queramos crear un coche nuevo)
function cargarSeguimiento() {
    $.get("/vehiculos/seguimiento", function(html) {
        $('#contenido').html(html);
    });
}

$(document).on('click', '#boton-seguimiento', function(e) {
    e.preventDefault();
    cargarSeguimiento();
});


// Uso de "Manuales"
$(document).on('click', '#boton-manuales', function(e) {
    e.preventDefault();

    $.get("/listado-manuales", function(html) {

        $("#contenido").html(html);
    })
});


// Uso de "Usuarios"
function cargarUsuarios() {
    $.get("/usuarios/listado", function(html) {
        $("#contenido").html(html);
    })
}

$(document).on('click', '#boton-usuarios', function(e) {
    e.preventDefault();
    cargarUsuarios();
});








// EN DESUSO
// Lo que utilizaba antes de implementar Spring Security

// Login sin Spring Security

// $(document).ready(function() {

    
//     $('form').on('submit', function(event){

//         //prevenir cocmportamiento predeterminado del submit
//         event.preventDefault();

//         //recogida datos
//         let usuario = $('#fusuario').val();
//         let pass = $('#fpass').val();


//         if(usuario !== "" && pass !== "") {
//             $.post("/login-proceso", {nombre: usuario, pass: pass}, function(respuesta) {
//                 if(respuesta === "OK") {
//                     $('#login').html
//                      (`<p>Hola, ${usuario}!</p>
//                         <br>
//                         <button id="boton-logout">Cerrar sesión</button>`);
//                 } else {
//                     alert("Error de credenciales");
//                 }
//             });
//         } else {
//             alert("Por favor, rellena todos los campos");
//         }
//         });

        //función boton limpiar
        // $(document).on('click', '#boton-limpiar', function() {
        //     $("#login").html(
        //     `<form>
        //         <div class="login-campos">
        //             <label for="usuario">Usuario: </label>
        //             <input type="text" id="fusuario" name="fusuario">
        //             <label for="pass">Contraseña: </label>
        //             <input type="password" id="fpass" name="fpass">
        //         </div>
        //         <div class="login-boton">
        //             <input type="submit" value="Iniciar sesión">
        //         </div>

        //     </form>`);
        // });


