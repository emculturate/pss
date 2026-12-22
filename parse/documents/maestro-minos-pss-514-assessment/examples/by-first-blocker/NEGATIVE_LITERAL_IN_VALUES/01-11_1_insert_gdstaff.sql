-- root_cause: NEGATIVE_LITERAL_IN_VALUES
-- path: minos/products/campus/transformations/11_1_insert_gdstaff.sql
-- lines: 50-97
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 67:0 token=-
-- message: Line 20:0 - unexpected input: '-' in rule script: -1,
-- blocker_chain: NEGATIVE_LITERAL_IN_VALUES
-- residual:  (PASS)
Insert Into ds_campus_gdstaff (
staff_id ,
first_name ,
last_name ,
full_name ,
active,
professor ,
tutor ,
advisor,
administration,
support,
coach,
study_hall_monitor,
created_at,
updated_at
)
VALUES (
-1,
'Unknown',
'Person',
'Person, Unknown',
'Yes',
'0',
'0',
'1',
'0',
'0',
'0',
'0',
now(),
now()
),
(
0,
'Inactive',
'Staff',
'Staff, Inactive',
'No',
'0',
'0',
'1',
'0',
'0',
'0',
'0',
now(),
now()
);