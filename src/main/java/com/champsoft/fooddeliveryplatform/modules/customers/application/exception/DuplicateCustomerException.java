package com.champsoft.fooddeliveryplatform.modules.customers.application.exception;

public class DuplicateCustomerException extends RuntimeException {

    public DuplicateCustomerException(String message) {
        super(message);
    }
}
