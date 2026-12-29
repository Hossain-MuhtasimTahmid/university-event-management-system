\set ON_ERROR_STOP on
BEGIN;
CREATE SCHEMA campus_demo;
SET LOCAL search_path TO campus_demo;
\ir schema.sql
\ir sample.sql
\ir report.sql
DO $$
BEGIN
  IF (SELECT count(*) FROM attendance_report) <> 3 OR EXISTS (
    SELECT * FROM attendance_report
    EXCEPT VALUES (1,'Network workshop',3,2,66.67),
                  (2,'Database clinic',1,0,0.00),
                  (3,'Open lab',0,0,NULL::numeric)
  ) THEN RAISE EXCEPTION 'Unexpected attendance result'; END IF;
  BEGIN
    INSERT INTO registrations(student_id,event_id) VALUES (1,1);
    RAISE EXCEPTION 'Duplicate registration accepted';
  EXCEPTION WHEN unique_violation THEN NULL;
  END;
END $$;
ROLLBACK;
