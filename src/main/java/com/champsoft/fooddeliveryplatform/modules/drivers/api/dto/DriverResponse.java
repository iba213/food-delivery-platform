package com.champsoft.fooddeliveryplatform.modules.drivers.api.dto;

import com.champsoft.fooddeliveryplatform.modules.drivers.domain.model.DriverStatus;

import java.util.UUID;

public record DriverResponse(UUID id, String name, String phone, DriverStatus status) {
}
