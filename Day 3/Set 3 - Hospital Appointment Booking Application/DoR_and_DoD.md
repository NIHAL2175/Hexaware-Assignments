# Definition of Ready (DoR) & Definition of Done (DoD) – Hospital Appointment Booking
**Project:** Hospital Appointment Booking Application (`HAB`)

---

## Definition of Ready (DoR) – 6 Checklist Items

1. Story is written in `As a / I want / so that` format with a clearly defined user persona (Patient, Doctor, or Hospital Receptionist).
2. Story passes **INVEST** (Independent, Negotiable, Valuable, Estimable, Small, Testable).
3. `Given / When / Then` acceptance criteria are clearly defined, including negative and edge cases (e.g., `'slot already taken'`, unavailable doctor, and invalid appointment details).
4. Story is estimated in Fibonacci Story Points by the whole team through Planning Poker.
5. UI wireframes/mockups and API contracts (e.g., doctor availability, appointment booking, cancellation, and notification endpoints) are attached or available.
6. Story is prioritised by the Product Owner in the Product Backlog based on business value and customer requirements.

---

## Definition of Done (DoD) – 6 Checklist Items

1. Code is complete, peer-reviewed, and merged into `main` with a successful CI build.
2. Unit tests and API/UI automated tests pass with a minimum of 80% coverage on new code.
3. All `Given / When / Then` acceptance criteria are verified by QA on staging devices (iOS and Android).
4. Performance and concurrency checks pass (e.g., duplicate appointment prevention, correct slot release after cancellation, and appointment lists loading in under 2 seconds).
5. Zero open Severity-1 or Severity-2 defects remain, and security and input-validation checks are successfully completed.
6. Product Owner has reviewed and accepted the completed user story.