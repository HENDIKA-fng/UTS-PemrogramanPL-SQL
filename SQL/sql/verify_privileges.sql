SELECT r.role_name,
       has_schema_privilege(r.role_name, 'social', 'USAGE') AS schema_usage,
       has_table_privilege(r.role_name, 'social.posts', 'SELECT') AS posts_select,
       has_table_privilege(r.role_name, 'social.posts', 'INSERT') AS posts_insert,
       has_table_privilege(r.role_name, 'social.posts', 'UPDATE') AS posts_update,
       has_table_privilege(r.role_name, 'social.posts', 'DELETE') AS posts_delete,
       has_sequence_privilege(r.role_name, 'social.posts_post_id_seq', 'USAGE') AS sequence_usage
FROM (VALUES ('campus_admin'), ('campus_lecturer'), ('campus_student')) AS r(role_name)
ORDER BY r.role_name;
