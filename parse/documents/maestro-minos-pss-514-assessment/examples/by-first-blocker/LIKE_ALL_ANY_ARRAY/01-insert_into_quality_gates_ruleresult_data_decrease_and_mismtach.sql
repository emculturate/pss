-- root_cause: LIKE_ALL_ANY_ARRAY
-- path: minos/products/aps/transformations/insert_into_quality_gates_ruleresult_data_decrease_and_mismtach.sql
-- lines: 4-268
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 155:45 token=ALL
-- message: Line 155:45 - unexpected input: 'ALL' in rule script: WHERE rank1.metric_name NOT lIKE ALL (ARRAY['matched%', 'row%',
-- blocker_chain: LIKE_ALL_ANY_ARRAY > SUBSTRING_FROM > STRING_LITERAL_BACKSLASH
-- residual:  (PASS)
INSERT INTO quality_gates_ruleresult
(product,
 job_id,
 validation_rule,
 group_name,
 group_value,
 status,
 status_message,
 metric_created_at,
 metric_updated_at)

SELECT fr.product,
       fr.job_id,
       fr.metric_name,
       fr.group_name,
       fr.group_value,
       CASE
           WHEN percent > (<dqg_threshold_decreasingdata>/100::decimal)
               THEN 'warning'
           ELSE
               'success'
           END AS status,
       CASE
           WHEN percent > (<dqg_threshold_decreasingdata>/100::decimal)
               THEN 'more than '|| <dqg_threshold_decreasingdata> || '% '|| 'decrease in ' ||
                    metric_name
           END AS statusmessage,
       fr.metric_created_at,
       fr.metric_updated_at
FROM (SELECT rank1.product,
             rank1.metric_name,
             rank1.group_name,
             rank1.job_id,
             rank1.group_value,
             rank2.metric_value as previous,
             rank1.metric_value as recent,
             CASE
                 WHEN rank2.metric_value = 0
                     THEN -1
                 WHEN rank2.metric_value > 0
                     THEN
                     ((rank2.metric_value - rank1.metric_value) * 1.0 / rank2.metric_value)
                 END  AS percent,
             rank1.metric_created_at,
             rank1.metric_updated_at
        FROM (SELECT *
                FROM (SELECT product,
                         metric_name,
                         group_name,
                         group_value,
                         metric_value,
                         metric_created_at,
                         metric_updated_at,
                         job_id,
                         dense_rank()
                         OVER (PARTITION BY product, metric_name,group_name,group_value ORDER BY metric_created_at DESC) AS ranking
                        FROM quality_gates_metric mr
                            WHERE  product = 'APS'
                        ) a
            WHERE ranking = 1) rank1
            LEFT JOIN
                    (SELECT *
                       FROM (SELECT product,
                                 metric_name,
                                 group_name,
                                 group_value,
                                 metric_value,
                                 metric_created_at,
                                 metric_updated_at,
                                 job_id,
                                 dense_rank()
                                 OVER (PARTITION BY product, metric_name,group_name,group_value ORDER BY metric_created_at DESC) AS ranking
                          FROM quality_gates_metric mr
                          WHERE product = 'APS'
                              ) a
            WHERE ranking = 2) rank2
                        ON rank1.product = rank2.product
                            AND rank1.metric_name = rank2.metric_name
            WHERE  rank1.metric_name = 'count of distinct academic year from aps_gdterm') fr

UNION ALL

SELECT fr.product,
       fr.job_id,
       fr.metric_name,
       fr.group_name,
       fr.group_value,
       CASE
           WHEN percent > <dqg_threshold_decreasingdata>/100::decimal
               THEN 'warning'
           ELSE
               'success'
           END AS status,
       CASE
           WHEN percent > <dqg_threshold_decreasingdata>/100::decimal
               THEN 'more than '|| <dqg_threshold_decreasingdata> ||'% ' || 'decrease in ' ||
                    split_part(metric_name, 'from', 2) ||' for year ' || COALESCE(fr.group_value, 'Missing Value')
        END AS statusmessage,
       fr.metric_created_at,
       fr.metric_updated_at
FROM (SELECT rank1.product,
             rank1.metric_name,
             rank1.group_name,
             rank1.job_id,
             rank1.group_value,
             rank2.metric_value AS previous,
             rank1.metric_value AS recent,
             CASE
                 WHEN rank2.metric_value = 0
                     THEN -1
                 WHEN rank2.metric_value > 0
                     THEN
                     ((rank2.metric_value - rank1.metric_value) * 1.0 / rank2.metric_value)
                 END  AS percent,
             rank1.metric_created_at,
             rank1.metric_updated_at
       FROM  (SELECT *
              FROM (SELECT product,
                         metric_name,
                         group_name,
                         group_value,
                         metric_value,
                         metric_created_at,
                         metric_updated_at,
                         job_id,
                         dense_rank()
                         over (partition by product,metric_name,group_name,group_value ORDER BY metric_created_at DESC) AS ranking
                    FROM quality_gates_metric mr
                     WHERE product = 'APS'
                    ) a
            WHERE ranking = 1) rank1
            LEFT JOIN
                (SELECT *
                  FROM (SELECT product,
                         metric_name,
                         group_name,
                         group_value,
                         metric_value,
                         metric_created_at,
                         metric_updated_at,
                         job_id,
                         dense_rank()
                         over (partition BY product,metric_name,group_name,group_value ORDER BY metric_created_at DESC) AS ranking
                            FROM quality_gates_metric mr
                             WHERE product = 'APS'
                         ) a
            WHERE ranking = 2) rank2
                ON rank1.product = rank2.product
                AND rank1.metric_name = rank2.metric_name
                AND COALESCE(rank1.group_value,'') = COALESCE(rank2.group_value, '')
                AND COALESCE(rank1.group_name,'') = COALESCE(rank2.group_name,'')
            WHERE rank1.metric_name NOT lIKE ALL (ARRAY['matched%', 'row%',
                    'count of distinct academic year from aps_gdterm', 'count of courses in increase forecast',
                    'count of courses in decrease forecast', 'count of courses in no_change forecast'
                    , 'count of coursekeys with invalid course schedule information in aps_gdcourse'])) fr

UNION ALL

SELECT fr.product,
       fr.job_id,
       fr.metric_name,
       fr.group_name,
       fr.group_value,
       CASE
           WHEN percent > (<dqg_threshold_forecast_coursecategory>/100::decimal) OR percent < -(<dqg_threshold_forecast_coursecategory>/100::decimal)
               THEN 'warning'
           ELSE
               'success'
           END AS status,
       CASE
           WHEN percent > (<dqg_threshold_forecast_coursecategory>/100::decimal)
               THEN 'more than '|| <dqg_threshold_forecast_coursecategory> || '% '|| 'courses in ' ||
                    SUBSTRING(metric_name FROM '\w+\W+\w+$') || ' decreased in aps_gdfacultycoursecredit for academic_year_and_term ' || COALESCE(group_value, 'Missing Value')
           WHEN percent < -(<dqg_threshold_forecast_coursecategory>/100::decimal)
               THEN 'more than '|| <dqg_threshold_forecast_coursecategory> || '% '|| 'courses in ' ||
                    SUBSTRING(metric_name FROM '\w+\W+\w+$') || ' increased in aps_gdfacultycoursecredit for academic_year_and_term ' || COALESCE(group_value, 'Missing Value')
           END AS statusmessage,
       fr.metric_created_at,
       fr.metric_updated_at
FROM (SELECT rank1.product,
             rank1.metric_name,
             rank1.group_name,
             rank1.job_id,
             rank1.group_value,
             rank2.metric_value AS previous,
             rank1.metric_value AS recent,
             CASE
                 WHEN rank2.metric_value = 0
                     THEN -1
                 WHEN rank2.metric_value > 0
                     THEN
                     ((rank2.metric_value - rank1.metric_value) * 1.0 / rank2.metric_value)
                 END  AS percent,
             rank1.metric_created_at,
             rank1.metric_updated_at
        FROM (SELECT *
                FROM (SELECT product,
                         metric_name,
                         group_name,
                         group_value,
                         metric_value,
                         metric_created_at,
                         metric_updated_at,
                         job_id,
                         dense_rank()
                         OVER (PARTITION BY product, metric_name,group_name,group_value ORDER BY metric_created_at DESC) AS ranking
                        FROM quality_gates_metric mr
                            WHERE  product = 'APS'
                        ) a
            WHERE ranking = 1) rank1
            LEFT JOIN
                    (SELECT *
                       FROM (SELECT product,
                                 metric_name,
                                 group_name,
                                 group_value,
                                 metric_value,
                                 metric_created_at,
                                 metric_updated_at,
                                 job_id,
                                 dense_rank()
                                 OVER (PARTITION BY product, metric_name,group_name,group_value ORDER BY metric_created_at DESC) AS ranking
                          FROM quality_gates_metric mr
                          WHERE product = 'APS'
                              ) a
            WHERE ranking = 2) rank2
                        ON rank1.product = rank2.product
                            AND rank1.metric_name = rank2.metric_name
                            AND rank1.group_name = rank2.group_name
                            AND COALESCE(rank1.group_value, '') = COALESCE(rank2.group_value, '')
            WHERE rank1.metric_name IN ('count of courses in increase forecast','count of courses in decrease forecast', 'count of courses in no_change forecast') ) fr

UNION ALL

SELECT fr.product,
       fr.job_id,
       fr.metric_name,
       fr.group_name,
       fr.group_value,
       CASE
           WHEN percent < 1 - (<dqg_threshold_datamismatch>/100::decimal)
               THEN 'error'
           ELSE
                    'success'
           END AS status,
       CASE
           WHEN percent < 1 - (<dqg_threshold_datamismatch>/100::decimal)
               THEN 'more than ' || <dqg_threshold_datamismatch> || '% ' || 'un' ||
                    metric_name || ' in year ' || COALESCE(fr.group_value, 'Missing Value')
           END AS statusmessage,
       fr.metric_created_at,
       fr.metric_updated_at
FROM (SELECT m.product,
             m.job_id,
             m.metric_name,
             m.group_name,
             m.group_value,
             m.metric_value AS percent,
             m.metric_created_at,
             m.metric_updated_at
      FROM quality_gates_metric m
      JOIN quality_gates_finalresult qgf on m.job_id = qgf.job_id
        AND m.product = qgf.product
      WHERE m.product = 'APS'
      AND m.metric_name LIKE 'matched%') fr;