SELECT 'TABLAS' AS objeto, COUNT(*) AS total FROM user_tables
UNION ALL
SELECT 'PRIMARY KEY', COUNT(*) FROM user_constraints WHERE constraint_type = 'P'
UNION ALL
SELECT 'FOREIGN KEY', COUNT(*) FROM user_constraints WHERE constraint_type = 'R'
UNION ALL
SELECT 'UNIQUE', COUNT(*) FROM user_constraints WHERE constraint_type = 'U' AND generated = 'USER NAME'
UNION ALL
SELECT 'CHECK', COUNT(*) FROM user_constraints WHERE constraint_type = 'C' AND generated = 'USER NAME'
UNION ALL
SELECT 'INDICES (tuyos)', COUNT(*) FROM user_indexes WHERE index_name LIKE 'IDX\_%' ESCAPE '\';