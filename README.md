# Food Delivery Platform

Food Delivery Platform is a DDD modular monolith built with Spring Boot 4, Java 17, Gradle, Flyway, H2, PostgreSQL, Swagger, and Spring HATEOAS.

## Bounded Contexts

- `customers`: manages customer profiles and delivery addresses
- `restaurants`: manages restaurants and their menu items
- `drivers`: manages driver availability
- `orders`: core orchestration module that validates customers and restaurants, assigns drivers, and returns aggregated order responses

## Architecture

Each module follows the same layered structure:

- `domain`: aggregates, value objects, invariants
- `application`: use-case services and ports
- `infrastructure`: JPA persistence and ACL adapters
- `api`: controllers, DTOs, and mappers

Cross-cutting concerns live under `shared`.

## Run Locally

Requirements:

- Java 17
- Docker Desktop optional for containerized run

Commands:

```powershell
.\gradlew.bat clean test
.\gradlew.bat bootRun
```

Useful URLs:

- Swagger UI: [http://localhost:8080/swagger-ui.html](http://localhost:8080/swagger-ui.html)
- H2 Console: [http://localhost:8080/h2-console](http://localhost:8080/h2-console)

H2 settings:

- JDBC URL: `jdbc:h2:mem:food_delivery_platform`
- Username: `sa`
- Password: empty

## Docker

Build and run:

```powershell
docker compose up --build
```

Containers:

- `food-delivery-postgres`
- `food-delivery-app`

The Docker deployment uses PostgreSQL and the same Flyway migration to create the schema and seed data.

## Sample Seed Data

Flyway seeds:

- 2 customers
- 2 restaurants
- 4 menu items
- 3 drivers

You can create orders immediately in Swagger using these example IDs:

- Customer: `11111111-1111-1111-1111-111111111111`
- Restaurant: `33333333-3333-3333-3333-333333333333`
- Menu items: `aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1`, `aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2`

## API Notes

- CRUD endpoints are available for customers, restaurants, drivers, and orders
- Order creation validates referenced customer and restaurant ids, checks menu-item availability, and auto-assigns an available driver
- Order responses include aggregated customer, restaurant, and driver information
- HATEOAS links are included on order responses for `self`, `orders`, and meaningful next actions such as `deliver` and `cancel`
