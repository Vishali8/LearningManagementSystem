LMS Database Design Summary

Design Choices
- Normalized schema to 3NF to reduce redundancy.
- Modular structure for scalability (Courses → Modules).
- Clear foreign key relationships for traceability.

Optimization Strategies
- Indexed foreign keys and frequently queried columns.
- Used EXPLAIN to analyze query plans and reduce nested loops.
- Applied CHECK constraints for data integrity.

Reporting Logic
- Defined "activity" as modules completed.
- Used aggregate functions and conditional logic for completion rates.
- Ensured joins are optimized with indexed keys.
