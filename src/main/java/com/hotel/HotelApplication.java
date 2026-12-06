package com.hotel;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication
public class HotelApplication extends SpringBootServletInitializer {

    // used when the app is deployed to Tomcat (SmartTomcat), which replaces web.xml
    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder builder) {
        return builder.sources(HotelApplication.class);
    }

    // used when you run this class directly
    public static void main(String[] args) {
        SpringApplication.run(HotelApplication.class, args);
    }
}
