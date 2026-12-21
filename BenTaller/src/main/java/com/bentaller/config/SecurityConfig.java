package com.bentaller.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

import jakarta.servlet.http.HttpServletResponse;

@Configuration
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
                .csrf(csrf -> csrf.disable()) // este deshabilitado es para el AJAX

                .headers(headers -> headers
                        .frameOptions(frame -> frame.sameOrigin()) // para que permita abrir pdfs siempre y cuando
                                                                   // vengan de mi propio servidor
                )

                .authorizeHttpRequests(auth -> auth

                        // Rutas públicas
                        .requestMatchers("/css/**", "/js/**", "/images/**", "/buscar-piezas", "/manuales/**",
                                "/obtener-anotaciones", "/listado-manuales", "/limpiar-filtro-matricula", "/registro", "/crear-usuario")
                        .permitAll()

                        // Rutas que requieren login
                        .requestMatchers("/vehiculos/**", "/guardar-anotacion").authenticated()

                        // Rutas de admin
                        .requestMatchers("/borrar-anotacion").hasRole("ADMIN")

                        .anyRequest().authenticated()

                )

                .exceptionHandling(exception -> exception
                        .authenticationEntryPoint((request, response, authException) -> {
                            if ("XMLHttpRequest".equals(request.getHeader("X-Requested-With"))) {
                                response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "No autorizado!");
                            } else {
                                // Si todo ok, redirige a index
                                response.sendRedirect("/");
                            }
                        }))
                .formLogin(form -> form
                        .loginPage("/") // Para que use la página principal, y no la de Spring Security
                        .loginProcessingUrl("/login") // Donde se procesa el login
                        .defaultSuccessUrl("/", true) // Si el login es correcto, llega aquí
                        .failureUrl("/?error=true") //Si el login no es correcto, llega aquí
                        .permitAll())
                .logout(logout -> logout
                        .logoutUrl("/logout")
                        .logoutSuccessUrl("/")
                        .permitAll());

        return http.build();
    }

    // BCrypt, el encriptador de contraseñas
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}
