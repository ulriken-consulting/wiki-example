---
name: kotlin-service-scaffold
description: Use when adding a new Kotlin controller/service/repository slice for a backend endpoint or use case, following this project's layered architecture.
---

# Kotlin Service Scaffold

## When to Use

The user wants to add a new endpoint or use case to a Kotlin backend service and there isn't an
existing similar slice to copy from directly.

## Required Instruction Files

- `standards/kotlin.md` (in the wiki)
- `standards/oracle-sql.md` (if the slice touches the database)

## Checklist

- [ ] Controller is thin — delegates to a service, no business logic inline.
- [ ] Service holds the business logic and is unit-testable with the repository mocked/faked.
- [ ] Repository interface is defined even if there's only one implementation yet.
- [ ] DTOs (request/response) are separate from any database entity type.
- [ ] A unit test exists for the service; an integration test exists if real SQL behavior matters.

## Template

```kotlin
// Controller — thin, delegates only
@RestController
@RequestMapping("/api/things")
class ThingController(private val thingService: ThingService) {
    @GetMapping("/{id}")
    fun getThing(@PathVariable id: Long): ThingResponse = thingService.getThing(id)
}

// Service — business logic lives here
@Service
class ThingService(private val thingRepository: ThingRepository) {
    fun getThing(id: Long): ThingResponse {
        val thing = thingRepository.findById(id)
            ?: throw NoSuchElementException("Thing $id not found")
        return ThingResponse(id = thing.id, name = thing.name)
    }
}

// Repository — interface first
interface ThingRepository {
    fun findById(id: Long): Thing?
}

data class ThingResponse(val id: Long, val name: String)
```

## Workflow

1. Define the request/response DTOs first — they describe the contract.
2. Define the repository interface the service needs, even before the implementation exists.
3. Implement the service with the business logic, unit-tested against a fake/mock repository.
4. Implement the controller as a thin pass-through.
5. If this needs a schema change, hand off to `oracle-schema-change` — don't write ad-hoc SQL
   inline in the repository implementation.

## Pitfalls

- Don't put validation or business rules in the controller "temporarily."
- Don't skip the repository interface even if there's only one real implementation — it's what
  makes the service testable without a database.
- Don't use `!!` to work around a nullable repository result — handle the not-found case
  explicitly.

## Resources

- `standards/kotlin.md` in the wiki for style and layering conventions.
