CREATE VIEW attendance_report AS
SELECT e.event_id, e.event_name,
       count(r.registration_id) AS registered,
       count(a.registration_id) FILTER (WHERE a.attendance_status = 'Present') AS present,
       round(100.0 * count(a.registration_id) FILTER (WHERE a.attendance_status = 'Present')
             / nullif(count(r.registration_id),0),2) AS attendance_pct
FROM events e
LEFT JOIN registrations r ON r.event_id = e.event_id AND r.registration_status = 'Registered'
LEFT JOIN attendance a ON a.registration_id = r.registration_id
GROUP BY e.event_id, e.event_name;

SELECT * FROM attendance_report ORDER BY event_id;
