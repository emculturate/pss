-- root_cause: DISTINCT_ON
-- path: minos/data_tests/testing_backfill_logic.sql
-- lines: 56-93
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 71:60 token=On
-- message: Line 19:60 - unexpected input: 'On' in rule script: From (Select Distinct On (Student_Id, Student_Term.Term_Id) Student_Id,
-- blocker_chain: DISTINCT_ON > ORDER_BY_IS_NULL > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES
-- residual: SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES (FAIL)
With Student_Term As (Select Column1 As Student_Id,
                             Column2 As Term_Id,
                             Column3 As College_Cd,
                             Column4 As Major_Cd,
                             Column5 As Concentration_Cd
                      From (Values ('A', '202001', Null, Null, Null),
                                   ('A', '202110', Null, 'BIO', Null),
                                   ('A', '202210', 'College of Sciences', 'CHEM', 'NOW_I_HAVE_A_CONCENTRATION'),
                                   ('A', '202310', Null, Null, Null)) As Raw_Values),
     Term_Info As (Select Column1 As Term_Id, Column2 As Start_Date
                   From (Values ('202001', '01-01-2020'),
                                ('202110', '01-01-2021'),
                                ('202210', '01-01-2022'),
                                ('202310', '01-01-2023')) As Raw_Values_For_Terms),
     First_Major_Term_Per_Student As (Select Student_Id, Term_Id, Term_Row, Major_Cd, College_Cd, Concentration_Cd
                                      From (Select Distinct On (Student_Id, Student_Term.Term_Id) Student_Id,
                                                                                                  Student_Term.Term_Id,
                                                                                                  Term_Row,
                                                     ROW_NUMBER() Over (Partition By Student_Id Order By Major_Cd Is Null , Term_Row) As Rn,
                                                Major_Cd, College_Cd, Concentration_Cd
                                            From Student_Term
                                                     Left Join (Select ROW_NUMBER() Over (Order By Start_Date) As Term_Row, Term_Id
                                                                From Term_Info) Terms
                                                               On Terms.Term_Id = Student_Term.Term_Id
                                            Order By Student_Id, Term_Id) Sub2
                                      Where Rn = 1)
Select First_Major_Term_Per_Student.Student_Id,
       Student_Term.Term_Id,
       Terms.Term_Row,
       First_Major_Term_Per_Student.Term_Row,
       First_Major_Term_Per_Student.Major_Cd,
       First_Major_Term_Per_Student.College_Cd,
       Student_Term.Major_Cd
From Student_Term
         Join First_Major_Term_Per_Student On First_Major_Term_Per_Student.Student_Id = Student_Term.Student_Id
         Left Join (Select ROW_NUMBER() Over (Order By Start_Date) As Term_Row, Term_Id From Term_Info) Terms
                   On Terms.Term_Id = Student_Term.Term_Id
Where Terms.Term_Row < First_Major_Term_Per_Student.Term_Row; 
