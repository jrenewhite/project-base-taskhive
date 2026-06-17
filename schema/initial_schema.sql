-- TaskHive starter schema

CREATE TABLE users_app (
  user_id INTEGER PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  team_name VARCHAR(80),
  active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
  project_id INTEGER PRIMARY KEY,
  project_name VARCHAR(140) NOT NULL,
  project_status VARCHAR(30) NOT NULL CHECK (project_status IN ('planning', 'active', 'paused', 'done')),
  starts_on DATE,
  due_on DATE
);

CREATE TABLE tasks (
  task_id INTEGER PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_title VARCHAR(160) NOT NULL,
  task_status VARCHAR(30) NOT NULL CHECK (task_status IN ('todo', 'in_progress', 'blocked', 'done')),
  priority_level VARCHAR(20) NOT NULL CHECK (priority_level IN ('low', 'medium', 'high')),
  due_on DATE
  -- TODO: decidir si hace falta story points o estimacion horaria.
);

CREATE TABLE task_assignments (
  assignment_id INTEGER PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(task_id),
  user_id INTEGER NOT NULL REFERENCES users_app(user_id),
  assigned_on DATE NOT NULL
);

CREATE TABLE task_updates (
  update_id INTEGER PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(task_id),
  update_note VARCHAR(240) NOT NULL,
  progress_percent INTEGER NOT NULL CHECK (progress_percent >= 0 AND progress_percent <= 100),
  created_at TIMESTAMP NOT NULL
  -- TODO: evaluar si conviene modelar comentarios o blockers por separado.
);
