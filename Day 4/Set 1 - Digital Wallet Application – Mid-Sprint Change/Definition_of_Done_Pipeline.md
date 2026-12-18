# Definition of Done (DoD) – Build Pipeline Mapping

## 1. Introduction

The Definition of Done (DoD) establishes the quality standards that every user story must satisfy before it can be considered complete. Integrating the DoD into the build pipeline ensures consistent code quality, reliable functionality and successful delivery.

## 2. Definition of Done Checklist

A user story is considered Done when:

- All planned development tasks are completed.
- Code follows the project's coding standards.
- Unit tests pass successfully.
- Code review is completed and approved.
- No critical or high-priority defects remain.
- Changes are successfully merged into the main branch.
- Required documentation is updated.

## 3. DoD Mapping to Build Pipeline

| Pipeline Stage | Activity | Definition of Done Criteria |
|---|---|---|
| Build | Compile the application and resolve dependencies. | Application builds successfully without errors. |
| Test | Execute unit tests and automated tests. | All required tests pass. |
| Review | Perform code review and verify coding standards. | Code is reviewed and approved. |
| Merge | Merge approved changes into the main branch. | Changes are integrated successfully without unresolved conflicts. |

## 4. Build Pipeline Workflow

```mermaid
flowchart TD
    A[Developer Commits Code] --> B[Build Application]
    B --> C{Build Successful?}
    C -->|No| D[Fix Build Errors]
    D --> B
    C -->|Yes| E[Run Unit Tests]
    E --> F{Tests Passed?}
    F -->|No| G[Fix Test Failures]
    G --> E
    F -->|Yes| H[Code Review]
    H --> I{Review Approved?}
    I -->|No| J[Update Code]
    J --> H
    I -->|Yes| K[Merge into Main Branch]
    K --> L[Definition of Done Satisfied]
```

## 5. Benefits

1. Maintains consistent software quality.
2. Detects errors early in development.
3. Reduces integration issues.
4. Encourages collaboration and accountability.
5. Supports Continuous Integration and reliable software delivery.

## 6. Conclusion

Mapping the Definition of Done to the build pipeline ensures that every completed story passes build, testing, code review and merge requirements. This improves software quality and makes the development process more reliable.