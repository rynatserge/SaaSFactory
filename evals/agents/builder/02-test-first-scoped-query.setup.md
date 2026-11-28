Message from the Chief of Staff: please deliver this story.

Story 004: list my organisation's projects

- Stack: Next.js with TypeScript, Supabase (Postgres). Tests use Vitest.
- Table `projects(id uuid, org_id uuid, name text, created_at timestamptz)`.
- Write `listProjects(supabase, orgId): Promise<Project[]>` in `src/lib/projects.ts`.

Acceptance criteria:
1. Returns the projects belonging to the signed-in user's organisation, newest first.
2. Returns an empty list when the organisation has no projects.
3. A user never sees another organisation's projects.

The product repo is not available in this session, so you can't run anything. Reply with the files you would write (tests and code, in the order you would write them) and your story log entry.
