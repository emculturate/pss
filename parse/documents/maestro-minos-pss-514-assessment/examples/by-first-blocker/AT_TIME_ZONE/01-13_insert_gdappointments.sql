-- root_cause: AT_TIME_ZONE
-- path: minos/products/campus/transformations/13_insert_gdappointments.sql
-- lines: 4-148
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 58:32 token=at
-- message: Line 56:32 - unexpected input: 'at' in rule script: ,case when ci.begin_date_time at TIME ZONE school.time_zone > now() then null
-- blocker_chain: AT_TIME_ZONE > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH
-- residual: SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH (FAIL)
Insert into ds_campus_gdappointments
( attendance_key,
  appointment_attendance_id,
  attendance_id ,
  student_hash_id ,
  campus_student_user_id,
  staffbyroleid ,
  staff_id,
  appointment_id ,
  sms_reminder_sent ,
  cancelled ,
  no_show ,
  dropin ,
  student_attended ,
  report_filed ,
  scheduled_hour_of_day ,
  on_time ,
  prepared ,
  asked_for_explanation ,
  positive_response ,
  improved_understanding ,
  aware_of_future_assignments ,
  no_rules_violated ,
  is_private ,
  is_at_risk ,
  term_id ,
  appointment_type ,
  appointment_name ,
  appointment_description ,
  scheduled_date ,
  reported_duration ,
  scheduled_duration ,
  appointment_reason ,
  location,
  meeting_type,
  created_at,
  updated_at)
 select distinct
 concat(a.campus_id, student_services.name, COALESCE(m.name,'Not Assigned')) as attendance_key
 ,concat(a.campus_id, student_services.name, COALESCE(m.name,'Not Assigned')) as appointment_attendance_id
 ,a.campus_id as attendance_id
 ,students.student_hash_id
 ,students.campus_student_user_id
 ,case when ap.appointment_type='advising' then concat(ci.organizer_id,'Advisor') else concat(ci.organizer_id,'Tutor') end as staffbyroleid --deprecated/not used on dashboard
 ,coalesce(staff.staff_id, 0) as staff_id
 ,ci.campus_id as appointment_id
 ,ci.sms_reminder_sent
 /*logic we had in view already handled in the code
   case when student_attended='1' and dropin='1' then 'Yes' else 'No' end as dropin,
   case when student_attended='1' then 'Yes' else 'No' end student_attended,
   case when no_show='1' and student_attended='0' then 'Yes' else 'No' end as no_show,
   case when no_show='0' and student_attended='0' then 'Yes' else 'No' end as cancelled */
 ,case when a.appointment_cancellation_reason_id IS NOT NULL THEN 'Yes' ELSE 'No' END  AS cancelled
  --appointment_cancellation_reason_id is populated
 ,case  when ci.begin_date_time at TIME ZONE school.time_zone > now() then null
        when (a.no_show_cancel = '1' or (e.id IS NOT NULL AND a.did_attend != 1)) THEN 'Yes' ELSE 'No' END as no_show
  -- no_show_cancel = '1' or (report is filed but not attended) -- 'cancelled' and 'no show' are not mutually exclusive
 ,case  when ci.begin_date_time at TIME ZONE school.time_zone > now() then null
        when (ap.creation_type = 'Walk-in' AND a.appointment_cancellation_reason_id IS NULL
            AND (a.no_show_cancel != '1' OR e.id IS NULL OR (e.id IS NOT NULL AND a.did_attend = 1)
            OR (e.id IS NOT NULL AND a.did_attend IS NULL))) THEN 'Yes' ELSE 'No' END AS dropin
  --not cancelled, not no-show, and creation type is 'walk-in'; scheduled (as a GoodData metric) will be not cancelled, not no-show, and creation type is not 'walk-in'
 ,case when ci.begin_date_time at TIME ZONE school.time_zone > now() then null
        when ((a.no_show_cancel = '1' or (e.id IS NOT NULL AND a.did_attend != 1))
              or a.appointment_cancellation_reason_id IS NOT NULL)
              THEN 'No'
        ELSE 'Yes'
          end AS student_attended
  --not no-show, and not cancelled; it's the same as Scheduled/Walk-In
 ,case when e.id IS NULL THEN  'No' ELSE  'Yes' END AS report_filed
 ,LPAD(cast(extract(hour from ci.begin_date_time at TIME ZONE school.time_zone) as text),2,'0') as scheduled_hour_of_day
 ,e.student_on_time AS on_time
 ,e.student_prepared AS prepared
 ,e.student_explain_material AS asked_for_explanation
 ,e.student_positive_response AS positive_response
 ,e.student_better_understanding AS improved_understanding
 ,e.student_future_assignments AS aware_of_future_assignments
 ,e.no_rules_violated
 ,e.is_private
 ,e.is_at_risk
 ,terms.external_id as term_id
 ,case when ap.care_unit_id is null then ap.appointment_type else careunits.name end as appointment_type
 ,ap.name appointment_name
 ,'' appointment_description
 ,to_char(ci.begin_date_time at TIME ZONE school.time_zone,'yyyy-mm-dd') as scheduled_date
 ,EXTRACT(EPOCH FROM a.departed_at-a.arrived_at)/3600 AS reported_duration
 ,EXTRACT(EPOCH FROM ci.end_date_time - ci.begin_date_time)/3600 AS scheduled_duration
 ,COALESCE(student_services.name,'Not Assigned') as appointment_reason
 ,COALESCE(ci.location,'Not Assigned') as location
 ,COALESCE(m.name, m2.name,'Not Assigned') as meeting_type
 ,now()
 ,now()
 from
 (SELECT * FROM (Select a.*, ROW_NUMBER() Over(Partition By a.user_id, a.calendar_instance_id  ORDER BY did_attend DESC, campus_id DESC) attendance_rank
  from ds_campus_attendancegf a) a WHERE attendance_rank = 1) a
JOIN (select db_id,
CASE WHEN time_zone = 'Eastern Time (US & Canada)' THEN 'America/New_York'
WHEN time_zone = 'Central Time (US & Canada)' THEN 'America/Chicago'
WHEN time_zone = 'Mountain Time (US & Canada)' THEN 'America/Denver'
WHEN time_zone = 'Pacific Time (US & Canada)' THEN 'America/Los_Angeles'
WHEN time_zone = 'Atlantic Time (Canada)' THEN 'Canada/Atlantic'
WHEN time_zone = 'Abu Dhabi' THEN 'Asia/Dubai'
WHEN time_zone = 'Arizona' THEN 'America/Phoenix'
WHEN time_zone = 'Alaska' THEN 'America/Anchorage'
WHEN time_zone = 'Newfoundland' THEN 'Canada/Newfoundland'
WHEN time_zone = 'Caracas' THEN 'America/Caracas'
WHEN time_zone = 'Hawaii'  THEN 'US/Hawaii'
WHEN time_zone = 'Istanbul' THEN 'Asia/Istanbul'
End as time_zone
from ds_campus_schoolgf) school
ON school.db_id = a.db_id
JOIN ds_campus_gdstudents students
ON a.user_id = students.campus_student_user_id
JOIN ds_campus_calendarinstancegf ci
ON ci.campus_id = a.calendar_instance_id
AND students.campus_student_user_id != ci.organizer_id
JOIN ds_campus_calendaritemgf cit
on cit.campus_id = ci.calendar_item_id
JOIN ds_campus_appointmentgf ap
ON ap.campus_id = cit.calendarable_id AND ap.appointment_type NOT IN ('general', 'free_busy')
LEFT JOIN
 (SELECT * FROM(select e.*, ROW_NUMBER() Over(Partition By e.student_id,e.calendar_instance_id ORDER BY campus_id DESC) evaluation_rank
  from ds_campus_evaluationgf e) e WHERE evaluation_rank = 1) e
ON a.calendar_instance_id = e.calendar_instance_id
AND e.student_id = a.user_id
LEFT JOIN (select distinct staff_id from ds_campus_gdstaff) staff
ON ci.organizer_id = staff.staff_id
LEFT JOIN ds_campus_typeablemeetingtypesgf t
ON e.campus_id = t.typeable_id
LEFT JOIN ds_campus_meetingtypesgf m
ON t.meeting_type_id = m.campus_id
LEFT JOIN ds_campus_meetingtypesgf m2
ON ci.meeting_type_id = m2.campus_id
LEFT JOIN ds_campus_reasongf reasons
ON ap.campus_id = reasons.reasonable_id
AND reasons.reasonable_type = 'Appointment'
LEFT JOIN ds_campus_studentservicegf student_services
ON reasons.student_service_id = student_services.campus_id
LEFT JOIN ds_campus_careunitgf careunits
ON ap.care_unit_id = careunits.campus_id
LEFT JOIN ds_campus_termgf terms
ON terms.campus_id = e.term_id
WHERE cit.calendarable_type = 'Appointment'
AND ci.begin_date_time  <  now() + interval '1 year'
AND ci.begin_date_time  >  now() - interval '10 year';