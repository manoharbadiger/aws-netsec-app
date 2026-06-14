# Employee Management Application

A simple Spring Boot REST API for managing employee records, built with Spring Boot, Spring Data JPA, and an H2 in-memory database.

## Features

- CRUD operations for employees (Create, Read, Update, Delete)
- Input validation (name, email, department required; valid email format)
- In-memory H2 database with web console
- Global exception handling for not-found errors

## Tech Stack

- Java 17
- Spring Boot 3.3.0
- Spring Web
- Spring Data JPA
- H2 Database
- Maven

## Project Structure

```
employee-app/
├── pom.xml
└── src/
    └── main/
        ├── java/com/example/employee/
        │   ├── EmployeeAppApplication.java
        │   ├── model/Employee.java
        │   ├── repository/EmployeeRepository.java
        │   ├── service/EmployeeService.java
        │   └── controller/
        │       ├── EmployeeController.java
        │       └── GlobalExceptionHandler.java
        └── resources/
            └── application.properties
```

## Getting Started

### Prerequisites

- Java 17 or higher
- Maven 3.6+

### Run the Application

```bash
mvn spring-boot:run
```

The application starts on `http://localhost:8080`.

### Build a JAR

```bash
mvn clean package
java -jar target/employee-app-1.0.0.jar
```

## API Endpoints

| Method | Endpoint               | Description              |
|--------|------------------------|---------------------------|
| GET    | `/api/employees`       | Get all employees         |
| GET    | `/api/employees/{id}`  | Get employee by ID        |
| POST   | `/api/employees`       | Create a new employee     |
| PUT    | `/api/employees/{id}`  | Update an existing employee |
| DELETE | `/api/employees/{id}`  | Delete an employee        |

### Sample Request Body (POST/PUT)

```json
{
  "name": "John Doe",
  "email": "john.doe@example.com",
  "department": "Engineering",
  "salary": 75000.00
}
```

## H2 Database Console

Access the H2 console at:

```
http://localhost:8080/h2-console
```

Connection details:
- **JDBC URL:** `jdbc:h2:mem:employeedb`
- **Username:** `sa`
- **Password:** *(leave blank)*

## Configuration

Application settings can be modified in `src/main/resources/application.properties`, including the server port (default `8080`) and database settings.
