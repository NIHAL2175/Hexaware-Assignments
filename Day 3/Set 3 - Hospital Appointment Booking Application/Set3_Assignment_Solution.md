# Set 3 – Hospital Appointment Booking Application

**Business Scenario:** A hospital group wants a mobile application for booking, rescheduling and cancelling doctor appointments, with reminder notifications.

---

## 1. Vision Statement & Stakeholder Mapping

### Product Vision Statement

> **For** patients and healthcare providers across our hospital group  
> **Who** face difficulties with manual appointment booking, long waiting times, missed consultations, and outdated doctor schedules,  
> **The** *MediSlot* Hospital Appointment Booking Application  
> **Is a** mobile-based healthcare appointment management platform  
> **That** enables patients to search doctors, book, reschedule, and cancel appointments, receive automated reminders, and allows doctors to manage their consultation schedules.  
> **Unlike** traditional phone-based appointment systems,  
> **Our product** provides real-time appointment availability, instant booking confirmations, automated notifications, and efficient doctor schedule management.

### Stakeholders Mapped to Scrum Roles

| Stakeholder | Scrum Role Mapping | Rationale |
|---|---|---|
| Hospital Management / Outpatient Department Head | Product Owner | Defines product goals, prioritises business requirements, and maximises product value. |
| Agile Project Manager / Delivery Lead | Scrum Master | Facilitates Scrum ceremonies, removes blockers, and ensures the team follows Agile practices. |
| Mobile Developers, Backend Developers, UI/UX Designers, QA Engineers | Developers | Design, develop, test, and deliver the hospital appointment booking application. |
| Patients and Caregivers | Customer | Primary users who search for doctors and book, reschedule, or cancel appointments. |
| Doctors | Customer (Internal Users) | Manage consultation hours, availability, leave schedules, and appointments. |
| Hospital Receptionists | Customer (Internal Users) | Monitor daily appointment schedules and assist patients with check-in. |

---

## 2. Four Epics & 12 User Stories

### Epics

1. **Doctor Search and Appointment Booking**
2. **Appointment Rescheduling and Cancellation**
3. **Appointment Reminder Notifications**
4. **Doctor Schedule Management**

### Initial 12 User Stories

| ID | Epic | User Story |
|---|---|---|
| US-01 | Doctor Search and Appointment Booking | As a patient, I want to search for doctors by name, specialty, or hospital branch, so that I can find a suitable doctor for my medical consultation. |
| US-02 | Doctor Search and Appointment Booking | As a patient, I want to view available appointment dates and time slots for a selected doctor, so that I can choose a convenient consultation time. |
| US-03 | Doctor Search and Appointment Booking | As a patient, I want to book an appointment with a selected doctor, so that I can reserve a consultation slot. |
| US-04 | Appointment Rescheduling and Cancellation | As a patient, I want to reschedule an existing appointment to another available slot, so that I can adjust my consultation when my schedule changes. |
| US-05 | Appointment Rescheduling and Cancellation | As a patient, I want to cancel an upcoming appointment, so that the reserved slot becomes available for other patients. |
| US-06 | Appointment Rescheduling and Cancellation | As a patient, I want to view the hospital's rescheduling and cancellation policy before confirming a change, so that I understand the applicable rules. |
| US-07 | Appointment Reminder Notifications | As a patient, I want to receive appointment reminders through SMS or push notifications, so that I do not forget my scheduled consultation. |
| US-08 | Appointment Reminder Notifications | As a patient, I want to receive an appointment confirmation notification after successful booking, so that I have proof of my appointment details. |
| US-09 | Appointment Reminder Notifications | As a patient, I want to manage my notification preferences, so that I can receive reminders through my preferred communication channel. |
| US-10 | Doctor Schedule Management | As a doctor, I want to define my weekly consultation hours and appointment slot duration, so that patients can book appointments only during my available hours. |
| US-11 | Doctor Schedule Management | As a doctor, I want to block unavailable dates and leave periods, so that patients cannot book appointments during my absence. |
| US-12 | Doctor Schedule Management | As a hospital receptionist, I want to view the daily appointment list with patient details and appointment status, so that I can manage patient check-ins efficiently. |

---

## 3. INVEST Review & Rewrites (Fixing Non-Independent / Non-Testable Stories)

### INVEST Review Findings

- **US-03** initially depends on the successful implementation of doctor search and slot viewing. It can be improved by defining booking as an independent capability with a selected doctor and slot as inputs.
- **US-12** initially uses the broad phrase "manage patient check-ins efficiently", which is difficult to measure and verify objectively.
- **US-07** should define measurable notification delivery conditions to make it testable.

### Rewritten Stories

1. **US-03 (Rewritten for Independence):**
   - *As a patient, I want to confirm a booking using a selected doctor's available slot, so that I can reserve my preferred consultation time without repeating the doctor search process.*

2. **US-12 (Rewritten for Testability):**
   - *As a hospital receptionist, I want to view the daily appointment list sorted by consultation time, displaying patient name, appointment ID, doctor name, and booking status, with the list loading within 2 seconds, so that I can process patient check-ins efficiently.*

3. **US-07 (Rewritten for Testability):**
   - *As a patient, I want to receive an SMS or push notification 24 hours and 2 hours before my scheduled appointment, so that I can prepare for my consultation on time.*

### INVEST Validation

| INVEST Principle | Validation |
|---|---|
| Independent | Stories can be developed and tested with minimal dependencies. |
| Negotiable | Implementation details can be discussed and refined by the team. |
| Valuable | Each story provides clear value to patients, doctors, or hospital staff. |
| Estimable | Requirements are sufficiently clear for the development team to estimate. |
| Small | Stories are appropriately sized for completion within a Sprint. |
| Testable | Each story has measurable outcomes and verifiable acceptance criteria. |

---

## 4. Acceptance Criteria (Given / When / Then) – Booking & Cancellation Stories

### Doctor Search and Booking Stories

#### US-01: Search Doctors

**Scenario 1 – Successful Doctor Search**

- **Given** the patient is on the Find a Doctor screen.
- **When** the patient selects the Cardiology specialty and Coimbatore hospital branch.
- **Then** the application displays matching cardiologists with their names, qualifications, experience, and available consultation details.

**Scenario 2 – No Doctors Found**

- **Given** the patient enters a specialty or doctor name that has no matching results.
- **When** the patient performs the search.
- **Then** the application displays a message stating "No doctors found. Please try another search."

#### US-02: View Available Appointment Slots

**Scenario 1 – Available Slots**

- **Given** the patient has selected a doctor.
- **When** the patient opens the appointment availability screen.
- **Then** the application displays the doctor's available dates and time slots.

**Scenario 2 – No Available Slots**

- **Given** the selected doctor has no available appointments for the chosen date.
- **When** the patient views the available slots.
- **Then** the application displays "No available slots for this date" and allows the patient to select another date.

#### US-03: Book Appointment

**Scenario 1 – Successful Appointment Booking**

- **Given** the patient has selected an available doctor, date, and time slot.
- **When** the patient clicks the Confirm Booking button.
- **Then** the system reserves the selected slot, creates an appointment record with status Booked, generates a unique Appointment ID, and displays the booking confirmation.

**Scenario 2 – Slot Already Taken**

- **Given** the patient is viewing a time slot that was previously available, but another patient has successfully booked that same slot.
- **When** the first patient clicks the Confirm Booking button.
- **Then** the system rejects the booking, prevents duplicate appointments, displays "Sorry, this slot is no longer available. Please select another slot.", and refreshes the available slot list.

**Scenario 3 – Missing Booking Details**

- **Given** the patient has not selected all required appointment details.
- **When** the patient clicks Confirm Booking.
- **Then** the application displays appropriate validation messages and does not create an appointment.

### Appointment Cancellation Stories

#### US-04: Reschedule Appointment

**Scenario 1 – Successful Rescheduling**

- **Given** the patient has an existing Booked appointment and a new available slot exists.
- **When** the patient selects Reschedule, chooses a new slot, and confirms the change.
- **Then** the system updates the appointment with the new date and time, releases the previous slot, and displays a rescheduling confirmation.

**Scenario 2 – New Slot Unavailable**

- **Given** the patient has selected a new appointment slot that is no longer available.
- **When** the patient confirms rescheduling.
- **Then** the system rejects the change, retains the original appointment, and asks the patient to select another available slot.

#### US-05: Cancel Appointment

**Scenario 1 – Successful Cancellation**

- **Given** the patient has an existing appointment with status Booked.
- **When** the patient selects Cancel Appointment, provides a cancellation reason, and confirms the cancellation.
- **Then** the system changes the appointment status to Cancelled, releases the reserved slot, and displays a cancellation confirmation.

**Scenario 2 – Cancellation Without Confirmation**

- **Given** the patient has opened the cancellation confirmation screen.
- **When** the patient selects Go Back instead of Confirm Cancellation.
- **Then** the appointment remains Booked and the reserved slot remains unavailable to other patients.

**Scenario 3 – Already Cancelled Appointment**

- **Given** the appointment has already been cancelled.
- **When** the patient attempts to cancel the same appointment again.
- **Then** the application displays "This appointment has already been cancelled" and does not create another cancellation request.

#### US-06: Display Cancellation Policy

**Scenario 1 – Policy Display**

- **Given** the patient has selected an existing appointment.
- **When** the patient selects Reschedule or Cancel Appointment.
- **Then** the application displays the applicable hospital policy before the final confirmation.

---

## 5. Prioritisation (Business Value vs. Effort), Planning Poker & Story Points vs. Hours

### Business Value vs. Effort Matrix + Planning Poker Estimates

| ID | Epic | User Story Summary | Business Value | Effort | Priority Rank | Story Points |
|---|---|---|---|---|---|---|
| US-10 | Doctor Schedule | Define weekly consultation hours and slot duration | High | Low | P1 (Must) | 3 |
| US-01 | Doctor Search & Booking | Search doctors by name, specialty, and branch | High | Low | P1 (Must) | 2 |
| US-02 | Doctor Search & Booking | View available appointment dates and slots | High | Medium | P1 (Must) | 3 |
| US-03 | Doctor Search & Booking | Book appointment with slot validation and duplicate prevention | High | High | P1 (Must) | 5 |
| US-05 | Rescheduling & Cancellation | Cancel appointment and release reserved slot | High | Low | P1 (Must) | 2 |
| US-04 | Rescheduling & Cancellation | Reschedule appointment to another available slot | High | Medium | P2 (Should) | 5 |
| US-11 | Doctor Schedule | Block leave dates and unavailable periods | High | Medium | P2 (Should) | 3 |
| US-07 | Reminders | Send automated 24-hour and 2-hour reminders | High | High | P2 (Should) | 5 |
| US-08 | Reminders | Send booking confirmation notification | High | Low | P2 (Should) | 2 |
| US-12 | Doctor Schedule | View daily appointment list for receptionists | Medium | Low | P2 (Should) | 3 |
| US-06 | Rescheduling & Cancellation | Display cancellation and rescheduling policy | Medium | Low | P3 (Could) | 1 |
| US-09 | Reminders | Manage SMS and push notification preferences | Low | Medium | P3 (Could) | 2 |
| **Total** | **4 Epics** | **12 User Stories** | | | | **36 Story Points** |

### Business Value vs. Effort Explanation

- **High Business Value / Low Effort:** Implement first because these features provide significant value with relatively little development effort.
- **High Business Value / High Effort:** Prioritise carefully because these features are important but require more development and testing.
- **Low Business Value / Low Effort:** Implement when higher-priority requirements are completed.
- **Low Business Value / High Effort:** Consider postponing until sufficient time and resources are available.

### Planning Poker Round

The team uses Planning Poker to estimate the complexity and effort of each user story.

**Planning Poker Fibonacci Scale:**

| Story Points | Meaning |
|---|---|
| 1 | Very small task |
| 2 | Small task |
| 3 | Medium task |
| 5 | Moderately complex task |
| 8 | Large and complex task |
| 13 | Very large task requiring further breakdown |

**Example Planning Poker Discussion – US-03 (Book Appointment)**

| Team Member | Estimated Story Points |
|---|---:|
| Developer 1 | 5 |
| Developer 2 | 8 |
| Developer 3 | 5 |
| QA Engineer | 5 |
| Team Consensus | **5** |

**Final Estimate:** 5 Story Points.

**Reason:** The booking functionality involves slot validation, database operations, appointment creation, concurrency handling, and testing. The team discusses different estimates and agrees on 5 points after clarification.

### How a Story Point Differs from an Hour

- **Story Points** measure the relative size of a user story based on complexity, effort, uncertainty, and risk. They help the team compare the size of different tasks and estimate Sprint capacity.
- **Hours** measure the actual time spent completing a task. They represent a time-based estimate and may vary depending on developer experience, interruptions, and technical challenges.
- For example, a booking feature estimated at 5 Story Points is more complex than a doctor search feature estimated at 2 Story Points, but it does not mean the booking feature will take exactly 2.5 times the number of hours.
- Story Points are used for relative estimation and Sprint planning, whereas hours are used for tracking actual time spent.

---

## 6. JIRA Backlog & DoR / DoD Checklists

### JIRA Backlog Structure

**Project Name:** Hospital Appointment Booking Application

**Project Key:** HAB

**Product Name:** MediSlot

**Epics:**

1. Doctor Search and Appointment Booking
2. Appointment Rescheduling and Cancellation
3. Appointment Reminder Notifications
4. Doctor Schedule Management

**Backlog:** 4 Epics and 12 User Stories.

### Definition of Ready (DoR) – Checklist

Before a user story is selected for a Sprint, it must satisfy the following conditions:

1. Story is written in the As a / I want / So that format with a clearly identified user persona.
2. Story follows the INVEST principles (Independent, Negotiable, Valuable, Estimable, Small, and Testable).
3. Acceptance criteria are clearly defined using Given / When / Then format.
4. Story is estimated using Fibonacci Story Points through team Planning Poker.
5. Required UI wireframes, API specifications, and integration requirements are available.
6. Story is prioritised by the Product Owner based on business value and customer requirements.
7. Dependencies and technical risks are identified and discussed.
8. Required test data and validation scenarios are identified.

### Definition of Done (DoD) – Checklist

A user story is considered complete only when all the following conditions are satisfied:

1. Code implementation is completed, peer-reviewed, and merged into the main branch.
2. Unit tests and API integration tests are successfully executed with at least 80% coverage on new logic.
3. All Given / When / Then acceptance criteria are verified by QA.
4. Input validation, authentication, and security checks are successfully completed.
5. Appointment booking, cancellation, and slot availability are tested to prevent duplicate bookings and incorrect schedule updates.
6. Zero open Critical or High-severity defects remain.
7. Application performance and notification delivery are verified against the agreed requirements.
8. Product Owner reviews and accepts the completed user story.

---