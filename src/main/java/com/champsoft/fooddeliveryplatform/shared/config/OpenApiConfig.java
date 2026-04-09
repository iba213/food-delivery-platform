package com.champsoft.fooddeliveryplatform.shared.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI foodDeliveryOpenApi() {
        return new OpenAPI().info(new Info()
                .title("Food Delivery Platform API")
                .description("DDD modular monolith for customers, restaurants, drivers, and order orchestration")
                .version("1.0.0"));
    }
}
