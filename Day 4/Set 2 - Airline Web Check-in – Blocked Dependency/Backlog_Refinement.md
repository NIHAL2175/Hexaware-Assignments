## Backlog Refinement

### 1. Objective

The purpose of backlog refinement is to review, clarify, prioritize and estimate upcoming user stories for the next sprint.

### 2. Top Five Backlog Stories

| ID | User Story | Priority | Story Points |
|---|---|---|---:|
| US-06 | As a passenger, I want to upgrade my seat using online payment. | High | 8 |
| US-07 | As a passenger, I want to receive check-in confirmation through email. | High | 3 |
| US-08 | As a passenger, I want to cancel my seat selection. | Medium | 5 |
| US-09 | As a passenger, I want to view my boarding pass history. | Medium | 3 |
| US-10 | As a passenger, I want to select meals during check-in. | Low | 5 |

### 3. Identify Oversized Story

**Original Story: US-06 – Seat Upgrade with Online Payment**

As a passenger, I want to upgrade my seat using online payment so that I can enjoy additional comfort during my flight.

Original Estimation: 13 Story Points

This story is considered oversized because it involves multiple activities, including seat availability, payment processing, payment confirmation and booking updates.

### 4. Split the Oversized Story

| New Story ID | User Story | Story Points |
|---|---|---:|
| US-06A | As a passenger, I want to view available upgrade seats. | 3 |
| US-06B | As a passenger, I want to select an available upgrade seat. | 3 |
| US-06C | As a passenger, I want to complete payment for my seat upgrade. | 5 |
| US-06D | As a passenger, I want to receive upgrade confirmation after successful payment. | 2 |
| | **Total** | **13** |

### 5. Re-estimation

The original story was estimated at 13 points.

After splitting, the four smaller stories have a combined estimate of 13 points.

This makes the work easier to understand, develop, test and track.

### 6. Refinement Discussion

- The team reviewed the acceptance criteria for all five stories.
- The payment-gateway dependency was identified.
- The oversized seat-upgrade story was split into smaller stories.
- The team discussed technical dependencies and testing requirements.
- Story estimates were reviewed and agreed upon.

### 7. Conclusion

Backlog refinement improves story clarity, identifies dependencies early and ensures that upcoming sprint work is ready for planning.