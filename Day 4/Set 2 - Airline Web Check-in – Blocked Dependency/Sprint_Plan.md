## Sprint Plan

### 1. Business Scenario

An airline's web check-in team is working on an 8-day sprint. The team consists of six members. During the sprint, the payment-gateway sandbox required for the seat-upgrade story becomes unavailable, creating a dependency-related impediment.

### 2. Team Capacity Calculation

| Parameter | Value |
|---|---:|
| Team Members | 6 |
| Working Days | 8 |
| Working Hours per Day | 8 |
| Focus Factor | 70% |

**Formula:**

Team Capacity = Team Members × Working Days × Hours per Day × Focus Factor

= 6 × 8 × 8 × 0.70

**Total Team Capacity = 268.8 productive hours**

### 3. Sprint Commitment

Since previous sprint velocity is not provided, the team uses an assumed planning velocity of 24 story points.

**Recommended Sprint Commitment: 24 Story Points**

The team will monitor progress and adjust the forecast if the dependency affects delivery.

### 4. Sprint Goal

Deliver a reliable airline web check-in experience that allows passengers to retrieve their booking, select seats, review passenger details and complete check-in.

### 5. Selected Sprint Backlog

| ID | User Story | Priority | Story Points |
|---|---|---|---:|
| US-01 | As a passenger, I want to retrieve my booking using my PNR and last name. | High | 5 |
| US-02 | As a passenger, I want to view available seats. | High | 5 |
| US-03 | As a passenger, I want to select an available seat. | High | 5 |
| US-04 | As a passenger, I want to review my passenger details. | Medium | 3 |
| US-05 | As a passenger, I want to download my boarding pass after successful check-in. | Medium | 6 |
| | **Total** | | **24** |

### 6. Definition of Ready (DoR) Checks

Each selected story must satisfy these conditions before entering the sprint:

1. User story is clearly written.
2. Acceptance criteria are documented.
3. Business value and priority are understood.
4. Dependencies are identified.
5. Story points are estimated.
6. Required designs and test data are available.
7. The story is small enough to complete within the sprint.

### 7. Sprint Execution Plan

| Sprint Period | Planned Activities |
|---|---|
| Day 1 | Sprint planning and booking retrieval development |
| Day 2 | Booking retrieval and seat availability |
| Day 3 | Seat selection development |
| Day 4 | Passenger details and integration |
| Day 5 | Seat-upgrade dependency assessment |
| Day 6 | Testing and bug fixing |
| Day 7 | Boarding pass generation and integration testing |
| Day 8 | Final validation and Sprint Review preparation |

### 8. Important Note

The payment-gateway sandbox dependency will be tracked separately as an impediment. The team will continue work on independent stories while the Scrum Master coordinates its resolution.