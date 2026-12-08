/*2025-03-04: customization is on calculated_field_11 to break out counselor name, this has since been fixed in the files 
switching to single file master - ccreekman*/

--Updates done to Counselor Fname, Counselor LName

select distinct
nullif(trim(regexp_replace(agg.primary_student_id,'"|[\\000-\\037\\177]','')),'') as primary_student_id,
agg.relationship_id,
nullif(trim(regexp_replace(agg.relationship_email,'"|[\\000-\\037\\177]','')),'') as relationship_email,
-- Adding regex to clean invalid chacters based on same code from Student Master wjl 9/25/2023
nullif(trim(regexp_replace(regexp_replace(agg.relationship_fname,'[\\s]',' '),'[^[:ascii:]]|[\\0]|"|[\\000-\\037\\177]','')),'') as relationship_fname,
nullif(trim(regexp_replace(regexp_replace(agg.relationship_lname,'[\\s]',' '),'[^[:ascii:]]|[\\0]|"|[\\000-\\037\\177]','')),'') as relationship_lname,
--agg.relationship_fname,
--agg.relationship_lname,
agg.relationship_email_optout_ind,
agg.relationship_mail_optout_ind,
agg.relationship_sms_optin_ind,
agg.relationship_sms_optout_ind,
agg.relationship_optout_ind,
agg.relationship_to_student,
agg.intake_dt

from (

--Relationship set 1 - parent/guardian
select distinct
stud_rship.primary_student_id,
stud_rship.relationship_id,
stud_rship.relationship_email_address as relationship_email,
stud_rship.relationship_first_name as relationship_fname,
stud_rship.relationship_last_name as relationship_lname,
stud_rship.relationship_email_opt_out_indicator as relationship_email_optout_ind,
stud_rship.relationship_mail_opt_out_indicator as relationship_mail_optout_ind,
stud_rship.relationship_sms_opt_in_indicator as relationship_sms_optin_ind,
stud_rship.relationship_sms_opt_out_indicator as relationship_sms_optout_ind,
stud_rship.relationship_opt_out_indicator_for_mail_email_phone as relationship_optout_ind,

case when pcm_relationship.eab_standard_value = 'Unmapped Value' 
and len(coalesce(stud_rship.relationship_id,'') || coalesce(stud_rship.relationship_email_address,'') || coalesce(stud_rship.relationship_first_name,'') || coalesce(stud_rship.relationship_last_name,'')) > 0 
then 'Parent/Guardian'
when len(coalesce(stud_rship.relationship_id,'') || coalesce(stud_rship.relationship_email_address,'') || coalesce(stud_rship.relationship_first_name,'') || coalesce(stud_rship.relationship_last_name,'')) > 0 
then pcm_relationship.eab_standard_value
else null
end as relationship_to_student,
stud_rship.intake_date as intake_dt

from <[Enroll360].[Student Relationship].{fulfillment}> as stud_rship

left outer join <[Enroll360].[Partner Code Mapping].{convert}> pcm_relationship
on (pcm_relationship.field_name = 'relationship_to_student'
and coalesce(stud_rship.relationship_to_student,'') = coalesce(pcm_relationship.partner_value,''))

where <where_statement>

union all

--Relationship set 2 - parent/guardian
select distinct
stud_rship.primary_student_id,
stud_rship.calculated_field_1 as relationship_id,
stud_rship.calculated_field_2 as relationship_email,
stud_rship.calculated_field_4 as relationship_fname,
stud_rship.calculated_field_5 as relationship_lname,
stud_rship.calculated_field_6 as relationship_email_optout_ind,
stud_rship.calculated_field_7 as relationship_mail_optout_ind,
stud_rship.calculated_field_8 as relationship_sms_optin_ind,
stud_rship.calculated_field_9 as relationship_sms_optout_ind,
stud_rship.calculated_field_10 as relationship_optout_ind,

case when pcm_relationship.eab_standard_value = 'Unmapped Value'
and len(coalesce(stud_rship.calculated_field_1,'') || coalesce(stud_rship.calculated_field_2,'') || coalesce(stud_rship.calculated_field_3,'') || coalesce(stud_rship.calculated_field_4,'')) > 0 
then 'Parent/Guardian'
when len(coalesce(stud_rship.calculated_field_1,'') || coalesce(stud_rship.calculated_field_2,'') || coalesce(stud_rship.calculated_field_3,'') || coalesce(stud_rship.calculated_field_4,'')) > 0 
then pcm_relationship.eab_standard_value
else null
end as relationship_to_student,
stud_rship.intake_date as intake_dt

from <[Enroll360].[Student Relationship].{fulfillment}> as stud_rship

left outer join <[Enroll360].[Partner Code Mapping].{convert}> pcm_relationship
on (pcm_relationship.field_name = 'relationship_to_student'
and coalesce(stud_rship.calculated_field_3,'') = coalesce(pcm_relationship.partner_value,''))

where <where_statement>

union all

--Relationship set 3 - admissions counselor
select distinct
stud_rship.primary_student_id,
stud_rship.calculated_field_11 as relationship_id,
stud_rship.calculated_field_12 as relationship_email,
														  
--stud_rship.calculated_field_14 as relationship_fname,
--stud_rship.calculated_field_15 as relationship_lname,
SUBSTRING(stud_rship.calculated_field_11, 1, POSITION(' ', stud_rship.calculated_field_11) - 1) as relationship_fname,
SUBSTRING(stud_rship.calculated_field_11, POSITION(' ', stud_rship.calculated_field_11) + 1, LEN(stud_rship.calculated_field_11)) as relationship_fname,													  
null as relationship_email_optout_ind,
null as relationship_mail_optout_ind,
null as relationship_sms_optin_ind,
null as relationship_sms_optout_ind,
null as relationship_optout_ind,

case when pcm_relationship.eab_standard_value = 'Unmapped Value'
and len(coalesce(stud_rship.calculated_field_11,'') || coalesce(stud_rship.calculated_field_12,'') || coalesce(stud_rship.calculated_field_13,'') || coalesce(stud_rship.calculated_field_14,'')) > 0 
then 'Counselor'
when len(coalesce(stud_rship.calculated_field_11,'') || coalesce(stud_rship.calculated_field_12,'') || coalesce(stud_rship.calculated_field_13,'') || coalesce(stud_rship.calculated_field_14,'')) > 0 
then pcm_relationship.eab_standard_value
else null
end as relationship_to_student,
stud_rship.intake_date as intake_dt

from <[Enroll360].[Student Relationship].{fulfillment}> as stud_rship

left outer join <[Enroll360].[Partner Code Mapping].{convert}> pcm_relationship
on (pcm_relationship.field_name = 'relationship_to_student'
and coalesce(stud_rship.calculated_field_13,'') = coalesce(pcm_relationship.partner_value,''))

where <where_statement>
														   
) agg

where coalesce(agg.relationship_id,'') ||
coalesce(agg.relationship_email,'') ||
coalesce(agg.relationship_fname,'') ||
coalesce(agg.relationship_lname,'') ||
coalesce(agg.relationship_email_optout_ind,'') ||
coalesce(agg.relationship_mail_optout_ind,'') ||
coalesce(agg.relationship_sms_optin_ind,'') ||
coalesce(agg.relationship_sms_optout_ind,'') ||
coalesce(agg.relationship_optout_ind,'') ||
coalesce(agg.relationship_to_student,'') <> ''
and coalesce(agg.primary_student_id,'') <> ''
