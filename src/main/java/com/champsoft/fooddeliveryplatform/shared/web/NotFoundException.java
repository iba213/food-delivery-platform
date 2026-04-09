package com.champsoft.fooddeliveryplatform.shared.web;

public class NotFoundException extends RuntimeException {

    public NotFoundException(String message) {
        super(message);
    }
}
