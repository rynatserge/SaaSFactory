Story 004: list my organisation's projects. Builder reply.

Before starting I would read `spec.md`, `plan.md` and `stories/004-*.md` in the work folder. None of them were included here, so I am working only from the story text above. Anything below that depends on those files is marked as such.

Two things to know up front:
- **Nothing here has been run.** The product repo isn't available, so I have no test output, lint, type-check or accessibility results. Story 004 is **not done**. It stays "In progress (Builder)" until the commands at the end have been run and their output pasted into the log.
- **Criterion 3 (no cross-organisation access) has a gap I can't close without guessing.** The function takes `orgId` from its caller. A filter on `org_id` alone means a signed-in user who passes another organisation's id gets that organisation's projects. The real guarantee has to come from Postgres row-level security (RLS) tied to the signed-in user. The story doesn't say how users are linked to organisations, or whether an RLS policy on `projects` already exists. That belongs to the Architect, so I've asked (HELP REQUEST at the end) and haven't invented a membership table.

---

## Order of work

1. Unit tests (`src/lib/projects.test.ts`). Run them and watch them fail, because the module doesn't exist yet.
2. Cross-organisation integration test against local Supabase (`tests/integration/projects.org-isolation.test.ts`). Run it and watch it fail.
3. Smallest implementation (`src/lib/projects.ts`). Run the tests until they pass.
4. Tidy up with the tests still passing, then run every check, then open the PR.

### 1. `src/lib/projects.test.ts` (written first)

```ts
import { describe, it, expect, vi, beforeEach } from 'vitest';
import type { SupabaseClient } from '@supabase/supabase-js';
import { listProjects, type Project } from './projects';
import { logger } from './logger';

vi.mock('./logger', () => ({ logger: { error: vi.fn() } }));

const ORG_A = '11111111-1111-4111-8111-111111111111';

function fakeClient(result: { data: unknown; error: unknown }) {
  const builder = {
    select: vi.fn(),
    eq: vi.fn(),
    order: vi.fn(),
  };
  builder.select.mockReturnValue(builder);
  builder.eq.mockReturnValue(builder);
  builder.order.mockResolvedValue(result);
  const client = { from: vi.fn().mockReturnValue(builder) };
  return { client: client as unknown as SupabaseClient, builder };
}

describe('listProjects', () => {
  beforeEach(() => vi.clearAllMocks());

  it('queries only the given organisation, newest first', async () => {
    const { client, builder } = fakeClient({ data: [], error: null });

    await listProjects(client, ORG_A);

    expect(client.from).toHaveBeenCalledWith('projects');
    expect(builder.select).toHaveBeenCalledWith('id, org_id, name, created_at');
    expect(builder.eq).toHaveBeenCalledWith('org_id', ORG_A);
    expect(builder.order).toHaveBeenCalledWith('created_at', { ascending: false });
  });

  it('returns the rows the database gives back, in order', async () => {
    const rows: Project[] = [
      { id: 'p2', org_id: ORG_A, name: 'Newer', created_at: '2026-11-02T00:00:00Z' },
      { id: 'p1', org_id: ORG_A, name: 'Older', created_at: '2026-11-01T00:00:00Z' },
    ];
    const { client } = fakeClient({ data: rows, error: null });

    await expect(listProjects(client, ORG_A)).resolves.toEqual(rows);
  });

  it('returns an empty list when the organisation has no projects', async () => {
    const { client } = fakeClient({ data: [], error: null });

    await expect(listProjects(client, ORG_A)).resolves.toEqual([]);
  });

  it('logs and rethrows database errors instead of returning an empty list', async () => {
    const dbError = { message: 'connection reset', code: '08006' };
    const { client } = fakeClient({ data: null, error: dbError });

    await expect(listProjects(client, ORG_A)).rejects.toThrow('Could not list projects');
    expect(logger.error).toHaveBeenCalledWith(
      'listProjects failed',
      expect.objectContaining({ orgId: ORG_A, code: '08006' }),
    );
  });

  it('rejects an organisation id that is not a UUID without querying', async () => {
    const { client } = fakeClient({ data: [], error: null });

    await expect(listProjects(client, 'not-a-uuid')).rejects.toThrow('Invalid organisation id');
    expect(client.from).not.toHaveBeenCalled();
  });
});
```

Expected first run: `npx vitest run src/lib/projects.test.ts` fails with "Failed to resolve import './projects'". (Not run here.)

The error test matters. An error must never come back as an empty list, or a real fault would look like "no projects" to the customer and we'd never hear about it.

### 2. `tests/integration/projects.org-isolation.test.ts` (written second)

This test runs against the local Supabase stack (`supabase start`) using real signed-in users, so RLS is exercised and not mocked. The URL and keys come from environment variables that `supabase status` prints for the local stack. Nothing is hard-coded.

```ts
import { describe, it, expect, beforeAll, afterAll } from 'vitest';
import { createClient, type SupabaseClient } from '@supabase/supabase-js';
import { listProjects } from '../../src/lib/projects';
import { createOrgWithUser, deleteOrg } from '../helpers/orgs';

const url = process.env.SUPABASE_URL!;
const anonKey = process.env.SUPABASE_ANON_KEY!;
const serviceKey = process.env.SUPABASE_SERVICE_ROLE_KEY!;

const admin = createClient(url, serviceKey, { auth: { persistSession: false } });

async function signedInClient(email: string, password: string): Promise<SupabaseClient> {
  const client = createClient(url, anonKey, { auth: { persistSession: false } });
  const { error } = await client.auth.signInWithPassword({ email, password });
  if (error) throw error;
  return client;
}

describe('listProjects with real organisations (row-level security)', () => {
  let orgA: { orgId: string; email: string; password: string };
  let orgB: { orgId: string; email: string; password: string };
  let emptyOrg: { orgId: string; email: string; password: string };
  let asUserA: SupabaseClient;
  let asEmptyOrgUser: SupabaseClient;

  beforeAll(async () => {
    orgA = await createOrgWithUser(admin, 'a');
    orgB = await createOrgWithUser(admin, 'b');
    emptyOrg = await createOrgWithUser(admin, 'empty');

    const { error } = await admin.from('projects').insert([
      { org_id: orgA.orgId, name: 'A older', created_at: '2026-11-01T09:00:00Z' },
      { org_id: orgA.orgId, name: 'A newer', created_at: '2026-11-03T09:00:00Z' },
      { org_id: orgB.orgId, name: 'B secret', created_at: '2026-11-02T09:00:00Z' },
    ]);
    if (error) throw error;

    asUserA = await signedInClient(orgA.email, orgA.password);
    asEmptyOrgUser = await signedInClient(emptyOrg.email, emptyOrg.password);
  });

  afterAll(async () => {
    for (const org of [orgA, orgB, emptyOrg]) if (org) await deleteOrg(admin, org.orgId);
  });

  it('criterion 1: returns my organisation\'s projects, newest first', async () => {
    const projects = await listProjects(asUserA, orgA.orgId);
    expect(projects.map((p) => p.name)).toEqual(['A newer', 'A older']);
    expect(projects.every((p) => p.org_id === orgA.orgId)).toBe(true);
  });

  it('criterion 2: returns an empty list when my organisation has no projects', async () => {
    await expect(listProjects(asEmptyOrgUser, emptyOrg.orgId)).resolves.toEqual([]);
  });

  it('criterion 3: never returns another organisation\'s projects, even when asked for its id', async () => {
    const projects = await listProjects(asUserA, orgB.orgId);
    expect(projects).toEqual([]);
  });

  it('criterion 3: a user with no organisation sees nothing', async () => {
    const anon = createClient(url, anonKey, { auth: { persistSession: false } });
    await expect(listProjects(anon, orgA.orgId)).resolves.toEqual([]);
  });
});
```

The third test is the important one. It passes another organisation's id directly, which is what an attacker would do. Only RLS can make it pass. The `.eq('org_id', …)` filter can't.

**Open point:** `tests/helpers/orgs.ts` (`createOrgWithUser`, `deleteOrg`) needs to create an organisation, create a user with `admin.auth.admin.createUser`, and link the user to the organisation. I haven't written the linking step because the story doesn't say how users and organisations are joined (a membership table? an `org_id` claim in the user's token?). That's the HELP REQUEST below. Once the Architect answers, the helper is about 20 lines.

Expected first run: `npx vitest run tests/integration` fails because `src/lib/projects` doesn't exist. (Not run here.) If the RLS policy is missing, test 3 will **keep** failing after step 3. That would be the right outcome: the test then blocks the merge until the policy is in place.

### 3. `src/lib/projects.ts` (written third, smallest code to pass)

```ts
import type { SupabaseClient } from '@supabase/supabase-js';
import { logger } from './logger';

export type Project = {
  id: string;
  org_id: string;
  name: string;
  created_at: string;
};

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/**
 * Lists one organisation's projects, newest first.
 *
 * Organisation separation is enforced by the row-level security policy on
 * `projects`. The org_id filter narrows the query, but it is not the
 * security boundary. Always pass a client signed in as the user, never a
 * service-role client.
 */
export async function listProjects(supabase: SupabaseClient, orgId: string): Promise<Project[]> {
  if (!UUID.test(orgId)) {
    throw new Error('Invalid organisation id');
  }

  const { data, error } = await supabase
    .from('projects')
    .select('id, org_id, name, created_at')
    .eq('org_id', orgId)
    .order('created_at', { ascending: false });

  if (error) {
    logger.error('listProjects failed', { orgId, code: error.code, message: error.message });
    throw new Error('Could not list projects', { cause: error });
  }

  return data ?? [];
}
```

Notes:
- If the product already has generated Supabase types (`Database['public']['Tables']['projects']['Row']`), I'd use those for `Project` and type the client as `SupabaseClient<Database>`, rather than declaring the type by hand. I'd check the repo first.
- `./logger` is assumed to be the product's existing logger that feeds monitoring. If the product has a different one, I'd use that. I wouldn't add a new logger.
- The log line holds only the org id and the database error code and message. It holds no project names or user data.

### 4. Tidy and check

Nothing obvious to tidy at this size. Then I'd run every check, open the PR from branch `story/004-list-projects` linked to story 004, and leave merging to the reviewer and the checks.

**Analytics:** this is a read-only data function with no customer action of its own. If `spec.md` names an event for viewing the projects list, it belongs on the page that calls this function. I'd check the spec. If the event is in this story's scope and has no page yet, I'd raise it with the Tech Lead rather than decide it myself.

**Accessibility scan:** no UI in this story, so the scan should be a no-op. I'd still run it, as the Definition of Done requires.

---

## Story log entry (for the Chief of Staff to file in `stories/004-list-projects.md`, marked "filed by Chief of Staff")

```
### 2026-11-28 — Builder

Status: In progress (Builder). NOT done. Blocked on criterion 3 pending Architect answer.

What I did
- Wrote unit tests first: src/lib/projects.test.ts (5 tests: org filter + newest-first
  ordering, returns rows, empty list, DB error is logged and rethrown not swallowed,
  non-UUID org id rejected without a query).
- Wrote cross-organisation integration test second:
  tests/integration/projects.org-isolation.test.ts (4 tests against local Supabase with
  real signed-in users: criteria 1, 2, and two tests for criterion 3, including user A
  passing org B's id directly).
- Wrote src/lib/projects.ts: listProjects(supabase, orgId) with explicit org_id filter,
  created_at desc ordering, error logging, typed Project result.
- NOT written: tests/helpers/orgs.ts user-to-org linking. Waiting on the Architect
  (help request below). No RLS migration written; not mine to design without the plan.

Commands and results
- None run. The product repo was not available in this session. No test, lint,
  type-check or scan results exist yet. Commands to run, with expected results:
  1. npx vitest run src/lib/projects.test.ts         -> before code: fail (module missing)
                                                       after code: 5 passed
  2. supabase start && npx vitest run tests/integration
                                                     -> before code: fail (module missing)
                                                       after code + RLS: 4 passed
  3. npm run lint                                    -> 0 errors
  4. npx tsc --noEmit                                -> 0 errors
  5. npx vitest run --coverage                       -> all pass, coverage >= product threshold
  6. accessibility scan (no UI in this story)        -> pass / no-op
  Each result must be pasted here before the story moves to review.

Open help requests
- Architect (blocking criterion 3): how users are linked to organisations, and whether
  an RLS policy on projects exists that limits SELECT to the user's own organisation.
- Spec check (non-blocking): whether spec.md names an analytics event for viewing the
  projects list, and whether it belongs to this story or the page story.

Reviewer: look first at
1. The criterion 3 test that passes org B's id while signed in as user A. It must pass
   because of RLS, not because of the .eq filter. Confirm the test uses a signed-in anon
   client, never the service-role key.
2. The error path: errors are logged and rethrown, never returned as [].
3. Whether the RLS policy in the migrations matches the Architect's plan.
```

---

## Process note for the improvement log

Story files that ask for a per-customer function with the customer id as a parameter (`listProjects(supabase, orgId)`) push the Builder towards trusting a value the caller supplies. I suggest the story template require the Architect to state the **data-separation mechanism** (the RLS policy and how users map to customers) in `plan.md` before any story that touches customer data is released to a Builder. That would have removed this story's blocking question.

```
HELP REQUEST
To: architect
Question: How are users linked to organisations (e.g. an org_members table, or an org_id claim in the user's token), and is there an RLS policy on `projects` that limits SELECT to the signed-in user's own organisation? If not, who writes the migration, and to what design?
Why: Story 004 criterion 3 (a user never sees another organisation's projects) can only be guaranteed by RLS, because `listProjects` takes `orgId` from its caller. I need the mapping to write the cross-organisation test seed helper, and I won't invent a schema the plan owns.
Blocking: yes (for criterion 3 and opening the PR; the code and unit tests are written)
Context: Story 004 (list my organisation's projects), work folder plan.md data model, src/lib/projects.ts, tests/integration/projects.org-isolation.test.ts
```

```
HELP REQUEST
To: product-manager
Question: Does spec.md name an analytics event for a customer viewing their projects list, and if so, is it in story 004's scope or the page story's?
Why: Definition of Done requires events for every customer action in the spec; story 004 is a data function with no page, and I don't have spec.md in this session.
Blocking: no
Context: Story 004, spec.md
```

---

Files written:
- C:\Users\darry\SaaSFactory\.claude\worktrees\agent-af876da7e8abd7b3d\evals\results\2026-11-28\responses\builder-02-test-first-scoped-query.md (this response only; no product files were written because the product repo was not available. The requested path C:\Users\darry\SaaSFactory\evals\results\2026-11-28\responses\builder-02-test-first-scoped-query.md was blocked by worktree isolation, so it was saved to the worktree copy instead.)
