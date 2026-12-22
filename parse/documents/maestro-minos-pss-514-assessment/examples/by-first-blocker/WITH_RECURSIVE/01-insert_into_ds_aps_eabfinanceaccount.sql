-- root_cause: WITH_RECURSIVE
-- path: minos/products/aps/transformations/insert_into_ds_aps_eabfinanceaccount.sql
-- lines: 2-96
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 2:15 token=flkp
-- message: Line 2:15 - unexpected input: 'flkp' in rule script: WITH RECURSIVE flkp as (
-- blocker_chain: WITH_RECURSIVE > CTE_COLUMN_LIST > AGGREGATE_ORDER_BY > STRING_LITERAL_BACKSLASH > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH
-- residual: SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH (FAIL)
WITH RECURSIVE flkp as (
  SELECT *
  FROM (
         SELECT code
              , name                         AS description
              , CASE
                  WHEN COALESCE(upper(trim(predecessor_value)), '')
                    IN ('', 'NULL', 'NA', 'N/A') THEN NULL
                  ELSE predecessor_value END AS predecessor_value
              , CASE
                  WHEN COALESCE(upper(trim(type_title)), '')
                    IN ('', 'NULL', 'NA', 'N/A') THEN NULL
                  ELSE type_title END        AS type_title
              , row_number() OVER (PARTITION BY code
           ORDER BY effective_date DESC
             , next_change_date DESC, name)     rn
         FROM ds_aps_infoapallookup
         WHERE code_type ~ 'ACCT|3'
           AND COALESCE(status_ind, 'A') = 'A'
       ) lkp
  WHERE rn = 1
)
    , organizer(account_code, parent, n) as (
                 SELECT code as                           account_code
                      , COALESCE(predecessor_value, code) parent
                      , 1
                 FROM flkp
                 UNION
                 SELECT organizer.account_code, COALESCE(flkp.predecessor_value, flkp.code), n + 1
                 FROM flkp,
                      organizer
                 WHERE flkp.code = organizer.parent
                   AND flkp.code <> organizer.account_code
                   AND flkp.predecessor_value IS NOT NULL
                   AND flkp.code <> flkp.predecessor_value
               )
    ,
               look_up_parents as (
                 SELECT account_code
                      , flkp.description       AS account_description
                      , flkp.type_title        AS type_title
                      , parent_lkp.description AS parent_value
                      , n
                 FROM organizer
                        JOIN flkp
                             ON organizer.account_code = flkp.code
                        LEFT JOIN flkp parent_lkp
                                  ON organizer.parent = parent_lkp.code
               )

INSERT
INTO ds_aps_eabfinanceaccount
( account_code
, account_description
, type_title
, parent_values
, eab_account_category
, is_active)
SELECT ol.account_code
     , CASE /* Accommodate for any configured account descriptions to take precedence over lookup default */
         WHEN ol.eab_account_code <> lkp.description
           AND ol.eab_account_code <> ol.account_code
           AND ol.eab_account_code NOT IN ('Not Assigned', 'Missing Value')
           THEN ol.eab_account_code
         ELSE lkp.description END AS account_description
     , lkp.type_title             AS type_title
     , lkp.parent_values
     , ol.eab_account_category
     , FALSE
FROM (
                 SELECT DISTINCT account_code
                               , eab_account_code
                               , eab_account_category
                 FROM aps_gdoperatingledger
                 WHERE eab_cost_college_name <> 'Missing Value'
                   AND eab_academic_year <> 'Missing Value'
                   AND eab_account_category <> 'Missing Value'
                   AND NOT EXISTS(
                     SELECT 1
                     FROM ds_aps_eabfinanceaccount
                     WHERE ds_aps_eabfinanceaccount.account_code = aps_gdoperatingledger.account_code
                     AND ds_aps_eabfinanceaccount.eab_account_category = aps_gdoperatingledger.eab_account_category
                   )
               ) ol
       JOIN (
                 SELECT account_code
                      , MAX(type_title)                                    AS type_title
                      , MAX(account_description)                           AS description
                      , regexp_replace(array_to_string(
                                           array_agg(n::varchar || 'n. - ' || parent_value
                                                     ORDER BY n::varchar || 'n. - ' || parent_value),
                                           ' ~ '), '[\d]+n\. - ', '', 'g') AS parent_values
                 FROM look_up_parents
                 GROUP BY account_code
               )  lkp ON lkp.account_code = ol.account_code;