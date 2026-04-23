package com.champsoft.fooddeliveryplatform.modules.orders.application.exception;

public class OrderConflictException extends RuntimeException {

    public OrderConflictException(String message) {
        super(message);
    }
}
