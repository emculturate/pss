-- root_cause: ARRAY_CONSTRUCTOR
-- path: minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_MultipleMajor.sql
-- lines: 3-118
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 82:73 token=,
-- message: Line 82:73 - unexpected input: ',' in rule script: adb_gdstudentmajorbyterm.student_id,
-- blocker_chain: ARRAY_CONSTRUCTOR
-- residual:  (PASS_WITH_FINDINGS)
WITH Doublemajorstudents AS (
    SELECT student_id, count(*)
    FROM (SELECT student_id, college_cd, major_cd
          FROM adb_gdstudentmajorbyterm,
               pa_configurations_configthreshold
          where product = 'CAMPUS'
            AND rule_type = 'IR_GRADUATION_LOGIC'
            AND value = 0
            AND major_cd != 'Missing Value'
          GROUP BY student_id, college_cd, major_cd
         ) groupingMajors
    GROUP BY student_id
    HAVING count(*) > 1
),     ---RETRIEVE STUDENT'S FINAL TERM'S TERM RANK NUMBER THAT IS NOT MISSING VALUE
     MaxGradMajorTermRank AS (
         SELECT Studentmajorterm.student_id,
                MAX(term.term_rank_number) AS FinalTermRankNumber
         FROM Doublemajorstudents
                  JOIN adb_gdstudentmajorbyterm Studentmajorterm
                       ON Doublemajorstudents.student_id = Studentmajorterm.student_id
                  JOIN adb_gdterm term
                       ON Studentmajorterm.term_id = term.term_id
         WHERE major_cd != 'Missing Value'
         GROUP BY Studentmajorterm.student_id
     ),---MATCH BASED ON Student ID
     GradEvent AS (
         SELECT MaxGradMajorTermRank.student_id,
                adb_gdterm.term_name AS FinalGradTermName,
                FinalTermRankNumber
         FROM MaxGradMajorTermRank
                  JOIN
              adb_unionstudentgraduationevent studentgradevent
              ON MaxGradMajorTermRank.student_id = studentgradevent.student_id
                  JOIN adb_gdterm ON MaxGradMajorTermRank.FinalTermRankNumber = adb_gdterm.term_rank_number
     ),
     ------JOIN TO FETCH College Name, Major Name
     TempDoubleMajorGradResults AS (
             SELECT      GradEvent.student_id,
                         GradEvent.FinalGradTermName   AS grad_term,
                         adb_gdterm.term_id            AS grad_term_id,
                         StudentMajorTerm.college_cd   AS grad_college_cd,
                         StudentMajorTerm.major_cd     AS grad_major_cd,
                         StudentMajorTerm.college_name AS grad_college_name,
                         StudentMajorTerm.major_name   AS grad_major_name,
                         StudentMajorTerm.degree_name  AS grad_degree_name,
                         StudentMajorTerm.degree_cd    AS grad_degree_cd,
                         StudentMajorTerm.concentration_cd
         FROM GradEvent
                  JOIN adb_gdterm ON
             GradEvent.FinalTermRankNumber = adb_gdterm.term_rank_number
                  JOIN adb_gdstudentmajorbyterm StudentMajorTerm ON
                 GradEvent.student_id = StudentMajorTerm.student_id
                 AND adb_gdterm.term_id = StudentMajorTerm.term_id
     )
INSERT
INTO adb_gdstudentmajorbyterm
(studentmajorbyterm_key,
 studentbyterm_key,
 student_id,
 term_id,
 major_cd,
 major_name,
 college_cd,
 college_name,
 degree_cd,
 degree_name,
 concentration_cd,
 concentration_name,
 registered_ind,
 undeclared_ind,
 grad_term,
 grad_college,
 grad_major,
 grad_degree,
 grad_term_id,
 grad_college_cd,
 grad_major_cd,
 grad_degree_cd)
SELECT DISTINCT ARRAY_TO_STRING(ARRAY [
                                      adb_gdstudentmajorbyterm.student_id,
                                      adb_gdstudentmajorbyterm.term_id,
                                      adb_gdstudentmajorbyterm.major_cd,
                                      adb_gdstudentmajorbyterm.college_cd,
                                      adb_gdstudentmajorbyterm.degree_cd,
                                      adb_gdstudentmajorbyterm.concentration_cd,
                                      TempDoubleMajorGradResults.grad_college_cd,
                                      TempDoubleMajorGradResults.grad_major_cd,
                                      TempDoubleMajorGradResults.grad_degree_cd,
                                      TempDoubleMajorGradResults.grad_term_id], '$') AS studentmajorbyterm_key,
       adb_gdstudentmajorbyterm.studentbyterm_key,
       adb_gdstudentmajorbyterm.student_id,
       adb_gdstudentmajorbyterm.term_id,
       adb_gdstudentmajorbyterm.major_cd,
       adb_gdstudentmajorbyterm.major_name,
       adb_gdstudentmajorbyterm.college_cd,
       adb_gdstudentmajorbyterm.college_name,
       adb_gdstudentmajorbyterm.degree_cd,
       adb_gdstudentmajorbyterm.degree_name,
       adb_gdstudentmajorbyterm.concentration_cd,
       adb_gdstudentmajorbyterm.concentration_name,
       adb_gdstudentmajorbyterm.registered_ind,
       adb_gdstudentmajorbyterm.undeclared_ind,
       TempDoubleMajorGradResults.grad_term,
       TempDoubleMajorGradResults.grad_college_name,
       TempDoubleMajorGradResults.grad_major_name,
       TempDoubleMajorGradResults.grad_degree_name,
       TempDoubleMajorGradResults.grad_term_id,
       TempDoubleMajorGradResults.grad_college_cd,
       TempDoubleMajorGradResults.grad_major_cd,
       TempDoubleMajorGradResults.grad_degree_cd
FROM TempDoubleMajorGradResults,
     adb_gdstudentmajorbyterm
WHERE TempDoubleMajorGradResults.student_id = adb_gdstudentmajorbyterm.student_id
AND (TempDoubleMajorGradResults.grad_major_name <> adb_gdstudentmajorbyterm.grad_major
       OR TempDoubleMajorGradResults.grad_degree_name <> adb_gdstudentmajorbyterm.grad_degree
        OR TempDoubleMajorGradResults.grad_college_name <> adb_gdstudentmajorbyterm.grad_college);