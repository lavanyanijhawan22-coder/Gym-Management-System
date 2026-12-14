GYM MANAGEMENT SYSTEM - DBMS SQL SOURCE CODE
=============================================

This ZIP contains the SQL source code and queries extracted and organized
from the uploaded DBMS project PDF (Phases 3 and 4).

FOLDER STRUCTURE
----------------
Phase_3/
  01_database_tables_and_sample_data.sql
      Creates Gym_Management, all seven tables, and sample records.
  02_verification_and_join_queries.sql
      SHOW TABLES, SELECT statements, SHOW CREATE TABLE, four JOIN queries,
      and two intentionally invalid constraint tests.

Phase_4/
  01_cursor_programs.sql
      UpdateExpiredMemberships and GenerateAttendanceSummary.
  02_stored_procedures.sql
      AddNewMembership and RecordMembershipPayment.
  03_user_defined_functions.sql
      CalculateRemainingDays and CalculateTotalPayment.
  04_triggers.sql
      BeforeMembershipInsert and BeforePaymentInsert.
  05_execution_order_and_final_checks.sql
      Final run order and verification SELECT statements.

HOW TO RUN
----------
1. Open MySQL Workbench.
2. Run Phase_3/01_database_tables_and_sample_data.sql first.
3. Run Phase_3/02_verification_and_join_queries.sql.
   The two statements marked EXPECTED TO FAIL are negative tests; run them
   separately and expect MySQL to reject them.
4. Run Phase_4 files in this order:
   01_cursor_programs.sql
   02_stored_procedures.sql
   03_user_defined_functions.sql
   04_triggers.sql
5. Run Phase_4/05_execution_order_and_final_checks.sql for final checks.

IMPORTANT NOTES
---------------
- The SQL uses the database/table/column names shown in the PDF.
- Demonstration IDs 304, 404, 305 and 405 must be unused before their
  corresponding INSERT/CALL demonstrations. If already used, change them
  to fresh IDs in the demonstration code.
- The trigger negative-test rows 306 and 406 are intentionally invalid.
  Execute those statements separately; they are expected to return errors.
- Phase 1 and Phase 2 of the PDF mainly contain case-study, ER modelling,
  relational schema and normalization documentation. The executable SQL
  source code is present in Phase 3 and Phase 4 and is included here.
- This ZIP organizes the SQL from the uploaded PDF; it does not contain
  execution screenshots or compiled application source code.
