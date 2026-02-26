# Secret Cleanup Test Repository

This is a test repository containing intentionally committed secrets for practicing GitHub secret cleanup procedures.

## ⚠️ WARNING
All credentials in this repository are **FAKE/DUMMY VALUES** created solely for testing secret cleanup tools and procedures.

## Purpose
- Test secret detection tools
- Practice BFG Repo-Cleaner or git-filter-repo
- Learn GitHub secret scanning
- Test cleanup procedures

## Running the Application

```bash
mvn spring-boot:run
```

## Endpoints

### Hello World
```
GET http://localhost:8080/
```
Returns: "Hello, World!"

### Greeting API
```
GET http://localhost:8080/api/greeting?name=Alice
```
Returns: Personalized greeting with timestamp

```
POST http://localhost:8080/api/greeting
Content-Type: application/json

{
  "greetingType": "Hi",
  "name": "Bob"
}
```
Returns: Custom greeting with timestamp

### Message History
```
GET http://localhost:8080/api/greeting/history
```
Returns: List of all generated messages

```
GET http://localhost:8080/api/greeting/count
```
Returns: Count of generated messages

### Actuator Endpoints
```
GET http://localhost:8080/actuator/health
GET http://localhost:8080/actuator/info
GET http://localhost:8080/actuator/metrics
```

## Technology Stack
- Java 17
- Spring Boot 3.2.2
- Maven
- JUnit 5
