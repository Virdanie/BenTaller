// Casos posibles a la hora de introducir usuarios

$(document).ready(function () {
    const urlParams = new URLSearchParams(window.location.search);

    // Si la URL tiene un ?error (SpringSecurity devuelve esta cadena en la url siempre que hay un error)
    if (urlParams.has("error")) {
        alert("El usuario no existe o la contraseña es incorrecta!");

    } else if (urlParams.has("error_duplicado")) {
        alert("Error. Este usuario ya existe!");

    } else if (urlParams.has("registrado")) {
        alert("Cuenta creada correctamente!");

    }

    // Limpiar url para que no entre en bucle
    if (window.location.search !== "") {
        window.history.replaceState({}, document.title, window.location.pathname);
    }

});