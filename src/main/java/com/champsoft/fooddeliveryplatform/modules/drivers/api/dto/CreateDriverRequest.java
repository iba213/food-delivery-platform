package com.champsoft.fooddeliveryplatform.modules.drivers.api.dto;

import com.champsoft.fooddeliveryplatform.modules.drivers.domain.model.DriverStatus;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record CreateDriverRequest(
        @NotBlank String name,
        @NotBlank String phone,
        @NotNull DriverStatus status
) {
}
