package com.champsoft.fooddeliveryplatform.modules.orders.application.exception;

public class OrderNotFoundException extends RuntimeException {

    public OrderNotFoundException(String message) {
        super(message);
    }
}
