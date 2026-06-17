TRUNCATE TABLE task_updates, task_assignments, tasks, projects, users_app RESTART IDENTITY CASCADE;

INSERT INTO users_app (user_id, full_name, team_name, active) VALUES
  (1, 'Andrea Ruiz', 'platform', TRUE),
  (2, 'Diego Nava', 'analytics', TRUE),
  (3, 'Fernanda Gil', 'platform', TRUE);

INSERT INTO projects (project_id, project_name, project_status, starts_on, due_on) VALUES
  (101, 'Task board redesign', 'active', '2026-06-01', '2026-06-30'),
  (102, 'Usage analytics cleanup', 'active', '2026-06-05', '2026-07-10'),
  (103, 'Billing sync review', 'planning', '2026-06-20', '2026-07-25');

INSERT INTO tasks (task_id, project_id, task_title, task_status, priority_level, due_on) VALUES
  (1001, 101, 'Refine backlog filters', 'in_progress', 'high', '2026-06-18'),
  (1002, 101, 'Fix board swimlanes', 'todo', 'medium', '2026-06-21'),
  (1003, 102, 'Rebuild retention query', 'blocked', 'high', '2026-06-17'),
  (1004, 102, 'Validate event taxonomy', 'done', 'medium', '2026-06-12');

INSERT INTO task_assignments (assignment_id, task_id, user_id, assigned_on) VALUES
  (1, 1001, 1, '2026-06-06'),
  (2, 1002, 3, '2026-06-10'),
  (3, 1003, 2, '2026-06-07'),
  (4, 1004, 2, '2026-06-05');

INSERT INTO task_updates (update_id, task_id, update_note, progress_percent, created_at) VALUES
  (501, 1001, 'UI draft accepted', 60, '2026-06-12 10:00:00'),
  (502, 1003, 'Blocked by missing source mapping', 25, '2026-06-13 16:15:00'),
  (503, 1004, 'Validation completed', 100, '2026-06-12 18:40:00');
