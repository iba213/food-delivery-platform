package com.champsoft.fooddeliveryplatform.modules.drivers.api.mapper;

import com.champsoft.fooddeliveryplatform.modules.drivers.api.dto.DriverResponse;
import com.champsoft.fooddeliveryplatform.modules.drivers.domain.model.Driver;
import org.springframework.stereotype.Component;

@Component
public class DriverApiMapper {

    public DriverResponse toResponse(Driver driver) {
        return new DriverResponse(driver.getId(), driver.getName(), driver.getPhone(), driver.getStatus());
    }
}
