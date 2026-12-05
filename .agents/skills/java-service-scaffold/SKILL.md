---
name: java-service-scaffold
description: Use when adding a new Java controller/service/repository slice for a backend endpoint or use case, following this project's layered architecture.
---

# Java Service Scaffold

## When to Use

The user wants to add a new endpoint or use case to a Java backend service and there isn't an
existing similar slice to copy from directly.

## Required Instruction Files

- `standards/java.md` (in the wiki)
- `standards/oracle-sql.md` (if the slice touches the database)

## Checklist

- [ ] Controller is thin — delegates to a service, no business logic inline.
- [ ] Service holds the business logic and is unit-testable with the repository mocked.
- [ ] Repository interface is defined even if there's only one implementation yet.
- [ ] DTOs (request/response, ideally `record` types) are separate from any database entity type.
- [ ] A unit test exists for the service; an integration test exists if real SQL behavior matters.

## Template

```java
// Controller — thin, delegates only
@RestController
@RequestMapping("/api/things")
public class ThingController {
    private final ThingService thingService;

    public ThingController(ThingService thingService) {
        this.thingService = thingService;
    }

    @GetMapping("/{id}")
    public ThingResponse getThing(@PathVariable long id) {
        return thingService.getThing(id);
    }
}

// Service — business logic lives here
@Service
public class ThingService {
    private final ThingRepository thingRepository;

    public ThingService(ThingRepository thingRepository) {
        this.thingRepository = thingRepository;
    }

    public ThingResponse getThing(long id) {
        return thingRepository.findById(id)
            .map(thing -> new ThingResponse(thing.id(), thing.name()))
            .orElseThrow(() -> new NoSuchElementException("Thing " + id + " not found"));
    }
}

// Repository — interface first
public interface ThingRepository {
    Optional<Thing> findById(long id);
}

public record ThingResponse(long id, String name) {}
```

## Workflow

1. Define the request/response DTOs first (prefer `record` types for simple ones).
2. Define the repository interface the service needs, even before the implementation exists.
3. Implement the service with the business logic, unit-tested against a mocked repository.
4. Implement the controller as a thin pass-through.
5. If this needs a schema change, hand off to `oracle-schema-change` — don't write ad-hoc SQL
   inline in the repository implementation.

## Pitfalls

- Don't put validation or business rules in the controller "temporarily."
- Don't return `null` instead of `Optional.empty()` from the repository.
- Don't skip the repository interface even if there's only one real implementation.

## Resources

- `standards/java.md` in the wiki for style and layering conventions.
