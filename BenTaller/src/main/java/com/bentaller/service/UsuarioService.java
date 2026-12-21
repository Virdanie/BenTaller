package com.bentaller.service;

import java.util.List;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.bentaller.model.Usuario;
import com.bentaller.repository.UsuarioRepository;

@Service
public class UsuarioService implements UserDetailsService {

    private final UsuarioRepository usuarioRepository;
    private final PasswordEncoder passwordEncoder;

    public UsuarioService(UsuarioRepository usuarioRepository, PasswordEncoder passwordEncoder) {
        this.usuarioRepository = usuarioRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // Para filtrar usuarios inactivos
    public List<Usuario> listarActivos() {
    return usuarioRepository.findByActivo(true);
    }

    @Override
    public UserDetails loadUserByUsername(String nombre) throws UsernameNotFoundException {

        Usuario usuario = usuarioRepository.findByNombre(nombre);

        if (usuario == null || !usuario.isActivo()) {
            throw new UsernameNotFoundException("Usuario no encontrado: " + nombre);
        }

        return User.builder()
                .username(usuario.getNombre())
                .password(usuario.getPass())
                .authorities(usuario.getRol())
                .build();
    }

    // Comprobar si es admin
    public boolean admin(Authentication auth) {
        return auth != null && auth.getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"));
    }

    // Registro de usuarios
    public Usuario registrar(Usuario usuario) throws Exception {
        Usuario existe = usuarioRepository.findByNombre(usuario.getNombre());

        // Comprobar si el usuario existe
        if (existe != null) {
            // Si el usuario existe y está "Activo", es un duplicado real
            if (existe.isActivo()) {
                throw new Exception("DUPLICADO");
            }

            // Si se está intentando crear un usuario que ya existía, es decir, estaba
            // "inactivo". Este paso se hace para respetar las anotaciones que un usuario
            // borrado haya podido hacer en algún momento
            existe.setPass(passwordEncoder.encode(usuario.getPass()));
            existe.setActivo(true);
            existe.setRol("ROLE_USER");
            return usuarioRepository.save(existe);
        }

        // Si el usuario no existe, se crea de forma normal
        usuario.setPass((passwordEncoder.encode(usuario.getPass()))); // Cifrar la contraseña con BCrypt
        usuario.setRol("ROLE_USER");
        usuario.setActivo(true);

        return usuarioRepository.save(usuario);
    }

    // Comprobar si el usuario es correcto
    public boolean validarUsuario(String nombre, String pass) {
        Usuario usuario = usuarioRepository.findByNombre(nombre);

        if (usuario != null) {
            // matches() se usa para comparar BCrypt con texto plano
            return passwordEncoder.matches(pass, usuario.getPass());
        }
        return false;
    }

    // Borrar usuario
    public void borrar(Integer idUsuario, String admin) throws Exception {
        Usuario usuarioBorrado = usuarioRepository.findByIdUsuario(idUsuario);

        // Comprobar que el usuario existe
        if (usuarioBorrado == null) {
            throw new Exception("NOT_FOUND");

        }

        // Que el admin no se pueda borrar a él mismo
        if (usuarioBorrado.getNombre().equals(admin)) {
            throw new Exception("ERROR_PROPIO_USUARIO");
        }

        usuarioBorrado.setActivo(false);
        usuarioRepository.save(usuarioBorrado);
    }
}


// En Spring Security, el método .roles("ADMIN") añade automáticamente el
// prefijo ROLE_ internamente