select distinct
src_donor_id
, donor_category_cd
, donor_category_desc
, gender
, birth_dt
, donor_deceased_ind
, donor_joint_mailing_ind
, individual_salutation
, joint_salutation
, fname
, lname
, mname
, prefix
, suffix
, nickname
, preferred_full_name
, preferred_joint_name
, preferred_joint_name_second
, spouse_id
, audience_segment_cd
, giving_society_name
, giving_officer_name
, household_id
, hh_primary
, donor_status_partner
, email_optout_ind
, mail_optout_ind
, solicit_optout_ind
,  contact_optout_ind
, intake_dt
, ask_partner
, pledge_status_partner
, athletic_donation_status_partner
, mailing_addressee_name
, salutation_email_partner
, salutation_mail_partner
, case 
	when pcm_email_optout_ind.eab_standard_value = 'Unmapped Value' then null
	else try_to_boolean(pcm_email_optout_ind.eab_standard_value)
	end as eab_email_optout_ind
, case 
	when pcm_mail_optout_ind.eab_standard_value = 'Unmapped Value' then null
	else try_to_boolean(pcm_mail_optout_ind.eab_standard_value)
	end as eab_mail_optout_ind
, case 
	when pcm_contact_optout_ind.eab_standard_value = 'Unmapped Value' then null
	else try_to_boolean(pcm_contact_optout_ind.eab_standard_value)
	end as eab_contact_optout_ind
, case 
	when c.SRC_DONOR_ID is not null then try_to_boolean(true)
	when pcm_solicit_optout_ind.eab_standard_value = 'Unmapped Value' then null
	else try_to_boolean(pcm_solicit_optout_ind.eab_standard_value)
	end as eab_solicit_optout_ind

from <[AMS].[Donor].{fulfillment}> d

left outer join <[AMS].[Partner Code Mapping].{convert}> pcm_email_optout_ind
on (pcm_first_gen.field_name = 'eab_email_optout_ind'
and coalesce(d.email_optout_ind,'') = coalesce(pcm_email_optout_ind.partner_value,''))

left outer join <[AMS].[Partner Code Mapping].{convert}> pcm_contact_optout_ind
on (pcm_contact_optout_ind.field_name = 'eab_contact_optout_ind'
and coalesce(d.contact_optout_ind,'') = coalesce(pcm_contact_optout_ind.partner_value,''))

left outer join <[AMS].[Partner Code Mapping].{convert}> pcm_mail_optout_ind
on (pcm_mail_optout_ind.field_name = 'eab_mail_optout_ind'
and coalesce(d.mail_optout_ind,'') = coalesce(pcm_mail_optout_ind.partner_value,''))

left outer join <[AMS].[Partner Code Mapping].{convert}> pcm_solicit_optout_ind
on (pcm_first_gen.field_name = 'eab_solicit_optout_ind'
and coalesce(d.solicit_optout_ind,'') = coalesce(pcm_solicit_optout_ind.partner_value,''))

left join (
select g.SRC_DONOR_ID from <[AMS].[Gifts].{final}> g
where g.GIFT_TYPE_DESC in ('Pledge','MG Pledge')
  and g.CURRENT_FISCAL_YEAR = case when (date_part(month, getdate())  between <fy_month_1> and 	<fy_month_2>) then date_part(year, getdate()) + 1 else date_part(year, getdate()) end
group by g.SRC_DONOR_ID
  ) c
 on c.SRC_DONOR_ID = d.SRC_DONOR_ID
												 
where d.src_donor_id is not null
