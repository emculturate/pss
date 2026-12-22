-- root_cause: INVALID_SQL_HASH_COMMENT
-- path: pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql
-- lines: 205-250
-- statement_kind: UPDATE
-- primary: REPORT_ERROR @ 248:39 token=APS
-- message: Line 51:39 - unexpected input: 'APS' in rule script: 'mb0hut4g6dvktorvj4naozikzvrpumqe' #APS dev provisioning
-- blocker_chain: INVALID_SQL_HASH_COMMENT
-- residual: INVALID_SQL_HASH_COMMENT (FAIL)
UPDATE public.gd_manager_masterprojectdataset 
 SET table_name = CASE WHEN dataset_name = 'dataset.staff'  THEN 'staff'	
	WHEN dataset_name = 'dataset.account'  THEN 'finance_account'	
	WHEN dataset_name = 'dataset.benchmarkcohort'  THEN 'benchmarkcohort'	
	WHEN dataset_name = 'dataset.benchmarkcourse'  THEN 'benchmarkcourse'	
	WHEN dataset_name = 'dataset.benchmarkcourseenrollment'  THEN 'benchmarkcourseenrollment' 
	WHEN dataset_name = 'dataset.benchmarkstudentcourses'  THEN 'benchmarkstudentcourses'	
	WHEN dataset_name = 'dataset.benchmarkstudentlineitems'  THEN 'benchmarkstudentlineitems'	
	WHEN dataset_name = 'dataset.campus'  THEN 'campus'	
	WHEN dataset_name = 'dataset.college'  THEN 'college'	
	WHEN dataset_name = 'dataset.concentration'  THEN 'concentration'	
	WHEN dataset_name = 'dataset.course'  THEN 'course'	
	WHEN dataset_name = 'dataset.coursedivision'  THEN 'coursedivision'	
	WHEN dataset_name = 'dataset.courselevel'  THEN 'courselevel'	
	WHEN dataset_name = 'dataset.coursetype'  THEN 'coursetype'	
	WHEN dataset_name = 'dataset.dataloadtimestamps'  THEN 'Unset'	
	WHEN dataset_name = 'dataset.department'  THEN 'department'	
	WHEN dataset_name = 'dataset.departmentaccess'  THEN 'departmentaccess'	
	WHEN dataset_name = 'dataset.eabcollegeprogram'  THEN 'program_college'	
	WHEN dataset_name = 'dataset.eabdegree'  THEN 'eabdegree'	
	WHEN dataset_name = 'dataset.eabfiscalperiod'  THEN 'fiscalperiod'	
	WHEN dataset_name = 'dataset.eabfiscalyear'  THEN 'fiscalyear'	
	WHEN dataset_name = 'dataset.eabmajor'  THEN 'eabmajor'	
	WHEN dataset_name = 'dataset.eabprogramdepartment'  THEN 'program_department'	
	WHEN dataset_name = 'dataset.eabstudentlevel'  THEN 'student_level'	
	WHEN dataset_name = 'dataset.facultycoursecredit'  THEN 'facultycoursecredit'	
	WHEN dataset_name = 'dataset.fund'  THEN 'finance_fund'	
	WHEN dataset_name = 'dataset.gradableind'  THEN 'gradableind'	
	WHEN dataset_name = 'dataset.institution'  THEN 'institution'	
	WHEN dataset_name = 'dataset.objectaccess'  THEN 'objectaccess'	
	WHEN dataset_name = 'dataset.operatingledger'  THEN 'operatingledger'	
	WHEN dataset_name = 'dataset.organization'  THEN 'finance_organization'	
	WHEN dataset_name = 'dataset.program'  THEN 'finance_program'	
	WHEN dataset_name = 'dataset.staffbyterm'  THEN 'staffbyterm'	
	WHEN dataset_name = 'dataset.staffcollege'  THEN 'college'	
	WHEN dataset_name = 'dataset.staffdepartment'  THEN 'department'	
	WHEN dataset_name = 'dataset.student'  THEN 'student'	
	WHEN dataset_name = 'dataset.studentclassification'  THEN 'student_classification'	
	WHEN dataset_name = 'dataset.studentcourses'  THEN 'studentcourses'	
	WHEN dataset_name = 'dataset.studentprimarymajorbyterm'  THEN 'studentmajorbyterm'	
	WHEN dataset_name = 'dataset.term'  THEN 'term'	
	ELSE table_name END
WHERE  master_project_id IN (
	 'mb0hut4g6dvktorvj4naozikzvrpumqe' 	#APS dev provisioning
	,'v5o7qwauvfh4x2r1pbcdbw9vbo9oan2i'		#APS IMPL Master
);