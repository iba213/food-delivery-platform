package com.champsoft.fooddeliveryplatform.modules.restaurants.application.exception;

public class RestaurantNotFoundException extends RuntimeException {

    public RestaurantNotFoundException(String message) {
        super(message);
    }
}
