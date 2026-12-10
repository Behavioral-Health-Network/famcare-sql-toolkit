/*
View Name: Q_BHN_MASTER_TABLE_DEPENDENCIES
Category: View Definitions

See docs/view-definitions/q-bhn-master-table-dependencies.md for full documentation.
*/

--ALTER VIEW dbo.Q_BHN_MASTER_TABLE_DEPENDENCIES AS
WITH [MASTER_VIEWS] AS (
	SELECT v.object_id, v.name AS [VIEW_NAME]
	FROM sys.views AS [v]
	JOIN sys.columns c1 ON c1.object_id = v.object_id AND c1.name = 'CODE'
	JOIN sys.columns c2 ON c2.object_id = v.object_id AND c2.name = 'DESCRIPTION'
	JOIN sys.columns c3 ON c3.object_id = v.object_id AND c3.name = 'STATUS'
	WHERE v.schema_id = SCHEMA_ID('dbo')
),
[BHN_SQL_OBJECTS] AS (
	SELECT DISTINCT REFERENCING_NAME
	FROM Q_BHN_VIEW_AND_TABLE_DEPENDENCIES
),
[USAGE] AS (
	SELECT DISTINCT
		REFERENCED_NAME = OBJECT_NAME(d.referenced_id)
	FROM sys.sql_expression_dependencies AS [d]
	WHERE OBJECT_NAME(d.referencing_id) IN (SELECT REFERENCING_NAME FROM BHN_SQL_OBJECTS)
		AND OBJECT_NAME(d.referenced_id) IN (SELECT VIEW_NAME FROM MASTER_VIEWS)
)
SELECT
	SOURCE_TYPE = 'MASTER_TABLE',
	SOURCE_NAME = UPPER(REFERENCED_NAME),
	SOURCE_ID = NULL,
	REFERENCED_OBJECT = UPPER(REFERENCED_NAME),
	NORMALIZED_OBJECT = UPPER(REFERENCED_NAME),

	PROGRAM_SCOPE =
		CASE 
			WHEN LOWER(REFERENCED_NAME) LIKE 'epicc_%' THEN 'single'
			WHEN LOWER(REFERENCED_NAME) LIKE 'yere_%' THEN 'single'
			WHEN LOWER(REFERENCED_NAME) LIKE 'ere_%' THEN 'single'
			WHEN LOWER(REFERENCED_NAME) LIKE 'bcr_%' THEN 'single'
			WHEN LOWER(REFERENCED_NAME) LIKE 'complex_care_%' THEN 'single'
			ELSE 'all'
		END,

	PROGRAMS =
		CASE 
			WHEN LOWER(REFERENCED_NAME) LIKE 'epicc_%' THEN 'epicc'
			WHEN LOWER(REFERENCED_NAME) LIKE 'yere_%' THEN 'yere'
			WHEN LOWER(REFERENCED_NAME) LIKE 'ere_%' THEN 'ere'
			WHEN LOWER(REFERENCED_NAME) LIKE 'bcr_%' THEN 'bcr'
			WHEN LOWER(REFERENCED_NAME) LIKE 'complex_care_%' THEN 'complex-care'
			ELSE ''
		END,

	LINEAGE_LEVEL = 1
FROM USAGE;
