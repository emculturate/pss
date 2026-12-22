-- root_cause: CONCAT_MIXED_WITH_ARITHMETIC
-- path: minos/products/aps/transformations/update_aps_gdterm_predictive_ind.sql
-- lines: 1-38
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 12:78 token=+
-- message: Line 12:78 - unexpected input: '+' in rule script: right(matching_term.eab_academic_year, 2)::int + 1)
-- blocker_chain: CONCAT_MIXED_WITH_ARITHMETIC
-- residual: CONCAT_MIXED_WITH_ARITHMETIC (FAIL)
WITH forecast_term
         AS -- Adding one year to term_id in ds_aps_indatasciencescore to be able to show forecast for next term in aps_gdcourse table
         (
             SELECT DISTINCT aps_gdterm.term_id
             FROM aps_gdterm
                      JOIN ((SELECT DISTINCT eab_term, eab_academic_year
                             FROM aps_gdterm
                                      JOIN ds_aps_indatasciencescore
                                           ON aps_gdterm.term_id = ds_aps_indatasciencescore.term_id)) matching_term -- To find the next term, we are first finding the matching term between aps_gdterm and ds_aps_indatasciencescore
                           ON aps_gdterm.eab_academic_year =
                              ((left(matching_term.eab_academic_year, 4)::int + 1) || '-' ||
                               right(matching_term.eab_academic_year, 2)::int + 1)
                               AND
                              aps_gdterm.eab_term = matching_term.eab_term -- For the matching terms found above, we find the corresponding eab_academic_year and add one year to it. Let's say this is 'next eab_academic_year'. For 'next eab_academic_year', we select the corresponding term_id that has the same eab_term as that of eab_term for the matching term found above.
         ),
-- find which terms are in the future, but does not have forecasts
     missing_forecast_term AS (
         SELECT term_id, eab_academic_year, eab_term
         FROM aps_gdterm
         WHERE NOT exists(
                 SELECT 1 FROM forecast_term WHERE aps_gdterm.term_id = forecast_term.term_id
             )
           AND aps_gdterm.term_start_date + 14 >= now()
           AND (aps_gdterm.eab_term IN (<terms_for_predictive_indicator>)
           OR (aps_gdterm.term_id like any (array[<termids_for_predictive_indicator>])
                AND <turn_on_term_id_for_predictive_indicator> = 'True'))
           )
-- update the corresponded previous term with predictive_indicator to be 'Yes', so the missing forecast terms would have forecasts
UPDATE aps_gdterm
SET predictive_indicator = 'Yes'
FROM missing_forecast_term
WHERE (aps_gdterm.eab_term = missing_forecast_term.eab_term
  OR aps_gdterm.term_id like any (array[<termids_for_predictive_indicator>]))
  AND aps_gdterm.eab_academic_year =
      ((left(missing_forecast_term.eab_academic_year, 4)::int - 1) || '-' ||
       right(missing_forecast_term.eab_academic_year, 2)::int - 1)
  AND now() >= term_start_date + INTERVAL '<days_for_predictive_indicator> DAY '
  AND <custom_update_aps_gdterm_predictive_ind> = 'false';