select DISTINCT
con.EAB_CONTACT_ID as eab_id,
null as partner_id,
con.eab_contact_type as contact_type,
con.OG_CONTACT_SOURCE_CALC as list_name,
con.firstname,
con.lastname,
null as preferred_name,
adr.addr_1 as address_1, 
adr.addr_2 as address_2,
adr.city,
adr.state, -- description (not an abbreviation)
adr.postal_cd as zip, -- updated from zip5 to include the additional zip4 in the postal_cd
CASE WHEN adr.country = 'United States' THEN Null else adr.postal_cd END as foreign_postal_code, -- Added case statement to address domestic records
adr.country as country,
con.email,
con.H_SCHOOL_GRADE_LEVEL_CALC as grade_level,
con.H_SCHOOL_GRAD_YEAR_CALC as grad_year
from <[Partner_Data_Platform].[ACS Contacts]> con	
	left join PDP.add__sourcecontact_clean_addr adr 
	on con.sourcecontact_id = adr.sourcecontact_id
	
INNER JOIN(
  SELECT DISTINCT acs_contact_id
FROM PDP.acs__contact_activity as act

INNER JOIN PDP.acs__emails as em on act.stat__email_id  = em.email_id
  
INNER JOIN PDP.acs__categories as categ ON em.category_id = categ.category_id
WHERE act.event = 'email.sent' 
AND lower(categ.title) LIKE '%inquiry%generation%' )atem on atem.acs_contact_id=xwalk.acs_contact_id	
	
	
	
where con.eab_contact_type = 'Student'
and con.H_SCHOOL_GRADE_LEVEL_CALC < '12'
order by con.lastname
 


/*con.source_contact_id = adr.sourcecontact_id
 
 
 select DISTINCT
count(con.sourcecontact_id) as total
from <[Partner_Data_Platform].[ACS Contacts]> con	
	left join PDP.add__sourcecontact_clean_addr adr 
	on con.sourcecontact_id = adr.sourcecontact_id
 where con.eab_contact_type = 'Student'
and con.H_SCHOOL_GRADE_LEVEL_CALC < '12'

 select *
 from PDP.add__sourcecontact_clean_addr adr
 
INNER JOIN(
  SELECT DISTINCT acs_contact_id
FROM PDP.acs__contact_activity as act

INNER JOIN PDP.acs__emails as em on act.stat__email_id  = em.email_id
  
INNER JOIN PDP.acs__categories as categ ON em.category_id = categ.category_id
WHERE act.event = 'email.sent' 
AND lower(categ.title) LIKE '%inquiry%generation%' )atem on atem.acs_contact_id=xwalk.acs_contact_id
 
 
 
 */
