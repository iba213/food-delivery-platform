package com.champsoft.fooddeliveryplatform.modules.orders.infrastructure.acl;

import com.champsoft.fooddeliveryplatform.modules.customers.application.service.CustomerCrudService;
import com.champsoft.fooddeliveryplatform.modules.customers.domain.model.Customer;
import com.champsoft.fooddeliveryplatform.modules.orders.application.port.out.CustomerLookupPort;
import org.springframework.stereotype.Component;

import java.util.UUID;

@Component
public class CustomerLookupAdapter implements CustomerLookupPort {

    private final CustomerCrudService customerCrudService;

    public CustomerLookupAdapter(CustomerCrudService customerCrudService) {
        this.customerCrudService = customerCrudService;
    }

    @Override
    public CustomerSummary requireCustomer(UUID customerId) {
        Customer customer = customerCrudService.requireExisting(customerId);
        return new CustomerSummary(customer.getId(), customer.getName());
    }
}
