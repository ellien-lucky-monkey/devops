package com.devops.service;

import com.devops.core.CoreUtils;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
@RestController
public class DevopsServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(DevopsServiceApplication.class, args);
    }

    @GetMapping("/")
    public String index() {
        return "Devops Service is running!";
    }

    @GetMapping("/hello")
    public String hello() {
        return CoreUtils.sayHello();
    }
}