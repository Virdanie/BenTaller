package com.bentaller;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.stereotype.Controller;

@SpringBootApplication
@Controller

public class BenTallerApplication {
	public static void main(String[] args) {
		SpringApplication.run(BenTallerApplication.class, args);
	}

	@GetMapping("/hola")
	public String hola(@RequestParam(value = "name", defaultValue = "World") String name) {
		return String.format("Hola %s!", name);
	}

	@GetMapping("/index") 
	public String mostrarIndex() {
		return "index";
	}



}
