# University event management | PostgreSQL

**How many registered students actually attended?** A club needs to distinguish an empty registration list from an event where nobody checked in. This nine-table coursework project turns registration and attendance records into an event-level report.

## Run the example

With PostgreSQL and psql installed, run `psql -d postgres -f demo.sql` from this folder using a role allowed to create schemas. The demo creates an isolated schema in a transaction, loads synthetic data, checks the output and duplicate registration constraint, then rolls back. It stops if the schema already exists.

| Event | Active registrations | Present | Attendance |
|---|---:|---:|---:|
| Network workshop | 3 | 2 | 66.67% |
| Database clinic | 1 | 0 | 0.00% |
| Open lab | 0 | 0 | NULL |

The workshop also has a cancelled registration. Filtering in the join excludes that registration while preserving events with no active participants. A missing check-in counts as no recorded attendance. A zero denominator returns NULL because there is no rate to report.

## How the records fit together

~~~mermaid
erDiagram
  CLUBS ||--o{ EVENTS : organizes
  VENUES ||--o{ EVENTS : hosts
  EVENTS ||--o{ REGISTRATIONS : receives
  STUDENTS ||--o{ REGISTRATIONS : makes
  REGISTRATIONS ||--o| ATTENDANCE : records
  EVENTS ||--o{ FEEDBACK : receives
  STUDENTS ||--o{ FEEDBACK : writes
  EVENTS ||--o{ EVENT_EXPENSES : incurs
  EVENTS ||--o{ EVENT_ANNOUNCEMENTS : publishes
~~~

[Schema](schema.sql) · [Synthetic records](sample.sql) · [Attendance query](report.sql) · [Repeatable checks](demo.sql)

The schema comes from a university team project. This portfolio version focuses on the attendance workflow and adds synthetic fixtures and regression checks. It uses registration IDs to link check-ins, so a student can attend multiple events without mixing their records. The schema does not enforce venue capacity or require attendance before feedback.
