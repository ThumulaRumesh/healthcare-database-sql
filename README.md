# Kandy General Hospital Database (SQL Server)

A fully normalized relational database design for a hospital's patient management system — covering patients, doctors, nurses, appointments, treatments, X-rays, and medicines — built in Microsoft SQL Server with role-based reporting queries for administrators, doctors, and nurses.

## Project Overview

Kandy General Hospital's manual record-keeping (paper logs, spreadsheets) led to duplicate patient records, double-booked appointments, and incomplete treatment histories. This project designs and implements a relational database to solve those problems through proper schema design, normalization, and constraint enforcement.

## Database Design

**Entities:** Patient, Doctor, Nurse, Appointment, Treatment, X-Ray, Medicine

**Key relationships:**
- Patient ↔ Appointment (1:M) — each appointment belongs to exactly one patient
- Doctor ↔ Appointment (1:M) — each appointment is handled by exactly one doctor
- Doctor ↔ Patient (M:N) — a doctor may treat many patients, and vice versa
- Doctor ↔ Nurse (M:N) — doctors and nurses may collaborate across multiple appointments
- Nurse ↔ Appointment (M:N) — multiple nurses can assist a single appointment
- Appointment ↔ Treatment (1:1) — each appointment has at most one treatment record
- Treatment ↔ Medicine (M:N) — a treatment can involve multiple medicines, each with its own dosage/frequency

See `ER_diagram.png` for the full entity-relationship diagram with cardinality and participation constraints.

## Normalization

The schema was normalized step by step from an unnormalized form (UNF) through 1NF, 2NF, and 3NF:

- **1NF** — removed multi-valued attributes (a single appointment could have multiple nurses, a single treatment could involve multiple medicines or X-rays) by introducing junction tables: `Appointment_Nurse`, `Treatment_XRay`, and `Treatment_Medicine`
- **2NF** — verified no partial dependencies exist on composite keys
- **3NF** — verified no transitive dependencies exist (e.g. `Medicine.Price` and `Medicine.Stock` depend only on `MedID`, never indirectly through `Treatment`)

The full normalization reasoning, ER diagram, and implementation notes are documented in `report.pdf`.

## Schema (9 tables, fully 3NF)

| Table | Purpose |
|---|---|
| `Patient` | Patient demographic and contact info |
| `Doctor` | Doctor info and specialty |
| `Nurse` | Nurse info |
| `Appointment` | Links a patient and doctor at a date/time, with status tracking |
| `Appointment_Nurse` | Junction table — which nurses assisted which appointments |
| `Treatment` | Diagnosis and prescription tied to one appointment |
| `Treatment_XRay` | X-rays/scans associated with a treatment |
| `Medicine` | Medicine catalog with price and stock |
| `Treatment_Medicine` | Junction table — which medicines (with dosage/frequency) were given in a treatment |

## Data Integrity Features

- **Primary/foreign keys** enforced across all relationships, including composite keys for many-to-many junction tables
- **CHECK constraints**: patient date of birth must be in the past; appointment date must be today or in the future; appointment status restricted to `'Scheduled'`, `'Completed'`, or `'Cancelled'`; medicine price must be positive; medicine stock cannot be negative
- **UNIQUE constraints** on contact numbers (patients, doctors, nurses) and on `Treatment.AppointmentID` (enforcing the 1:1 relationship with Appointment)
- **NOT NULL constraints** on all essential fields

## Sample Queries

The script includes 8 role-based reporting queries, including: viewing a patient's appointment history, listing all medicines prescribed to a patient, finding doctors by specialty, a doctor's upcoming appointment schedule, a nurse's assigned appointments, low-stock medicine alerts, and identifying the most frequently prescribed medicine (using joins, aggregation, and sorting).

## How to Run

1. Open `kandy_hospital_database.sql` in SQL Server Management Studio (or another SQL Server-compatible client)
2. Execute the script — it creates the database, all 9 tables, inserts sample data, and runs the reporting queries
3. Review `ER_diagram.png` for the visual schema and `Hospital_Database_Report.pdf` for the full design rationale and normalization walkthrough

## Tech Stack

Microsoft SQL Server, T-SQL