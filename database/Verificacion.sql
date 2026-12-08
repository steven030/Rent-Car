
-- En RENTCAR: vistas, procedimientos, triggers, jobs y link
SELECT object_type, COUNT(*) FROM user_objects
 WHERE object_type IN ('VIEW','PROCEDURE','TRIGGER') GROUP BY object_type;
SELECT object_type, object_name FROM user_objects WHERE status = 'INVALID';
SELECT job_name, enabled, state FROM user_scheduler_jobs;
SELECT db_link FROM user_db_links;

-- En SYS-PDB: usuarios y sinónimos
SELECT username FROM dba_users WHERE username IN ('RC_ADMIN','RC_AGENTE','RC_CONSULTA');
SELECT synonym_name FROM dba_synonyms WHERE table_owner = 'RENTCAR';