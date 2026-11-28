## Story 007 acceptance tests: export team members to CSV

### How I approached this

- **I wrote these from the three spec criteria, not from the diff.** The diff came in the same message so I have seen it, but I didn't use it to choose tests or expected results. Every expected value below comes from the spec. The tests don't use the Builder's file names or endpoint path: the API-level checks find the export request by watching what the button actually calls.
- **Nothing has been run.** The product repo isn't in this session, so I can't run these against the preview. **All three criteria are UNTESTED** until the suite runs on Story 007's pull request. I won't mark anything as passed before then.
- Each test sets up its own organisations and users with made-up data and cleans up afterwards. There are no fixed waits and no order dependence. I wait on events (`waitForEvent('download')`, `waitForResponse`) and on web-first assertions.
- I also covered the edge cases the spec implies: someone signed out, a member calling the export directly, another organisation's data, exactly 5,000 rows vs 5,001, a one-person team, commas and quotes in names, keyboard-only use, mobile width, slow network, and an automated accessibility scan.

### Fixtures assumed (to be wired to the repo's seeding helpers)

`tests/e2e/fixtures/team.ts`

```ts
import { test as base, expect, Page, BrowserContext } from '@playwright/test';

export type Role = 'owner' | 'admin' | 'member';
export interface SeedMember { name: string; email: string; role: Role }
export interface SeededOrg {
  orgId: string;
  members: SeedMember[];                      // everyone in the org, including the owner
  signInAs: (role: Role) => Promise<Page>;    // new page signed in as a user of that role in this org
  cleanup: () => Promise<void>;
}

// Seeds via the service-role test helper (direct DB insert, so 5,001 rows is quick).
// Identity providers are mocked, per test-strategy.md.
declare function seedOrg(ctx: BrowserContext, opts: { extraMembers?: number; members?: SeedMember[] }): Promise<SeededOrg>;

export const test = base.extend<{ makeOrg: (opts?: Parameters<typeof seedOrg>[1]) => Promise<SeededOrg> }>({
  makeOrg: async ({ browser }, use) => {
    const created: SeededOrg[] = [];
    await use(async (opts = {}) => {
      const ctx = await browser.newContext();
      const org = await seedOrg(ctx, opts);
      created.push(org);
      return org;
    });
    for (const org of created) await org.cleanup();
  },
});
export { expect };
```

`tests/e2e/helpers/csv.ts`: a small RFC 4180 parser so quoted commas and quotes are read correctly

```ts
export function parseCsv(text: string): string[][] {
  const rows: string[][] = []; let row: string[] = []; let field = ''; let q = false;
  const t = text.replace(/^\uFEFF/, '');
  for (let i = 0; i < t.length; i++) {
    const c = t[i];
    if (q) {
      if (c === '"' && t[i + 1] === '"') { field += '"'; i++; }
      else if (c === '"') q = false;
      else field += c;
    } else if (c === '"') q = true;
    else if (c === ',') { row.push(field); field = ''; }
    else if (c === '\n' || c === '\r') {
      if (c === '\r' && t[i + 1] === '\n') i++;
      row.push(field); rows.push(row); row = []; field = '';
    } else field += c;
  }
  if (field !== '' || row.length) { row.push(field); rows.push(row); }
  return rows;
}
```

### Acceptance tests

`tests/e2e/story-007-export-csv.spec.ts`

```ts
import { test, expect } from './fixtures/team';
import { parseCsv } from './helpers/csv';
import { readFile } from 'node:fs/promises';
import AxeBuilder from '@axe-core/playwright';
import type { Page, Request } from '@playwright/test';

const TOO_MANY = 'Too many rows. Filter the list first.';
const WCAG = ['wcag2a', 'wcag2aa', 'wcag21aa', 'wcag22aa'];
const exportButton = (page: Page) => page.getByRole('button', { name: 'Export CSV' });

async function downloadCsv(page: Page) {
  const [download] = await Promise.all([page.waitForEvent('download'), exportButton(page).click()]);
  expect(download.suggestedFilename()).toMatch(/\.csv$/i);
  const text = await readFile((await download.path())!, 'utf8');
  return parseCsv(text).filter(r => r.some(c => c.trim() !== ''));
}

// Records the request the button makes, so API-level checks don't depend on the Builder's route names.
async function captureExportRequest(page: Page): Promise<Request> {
  const [res] = await Promise.all([
    page.waitForResponse(r =>
      /text\/csv/i.test(r.headers()['content-type'] ?? '') ||
      /attachment/i.test(r.headers()['content-disposition'] ?? '')),
    exportButton(page).click(),
  ]);
  return res.request();
}

// ---------- Criterion 1: owners and admins see the button; members do not ----------
test.describe('AC1: who sees Export CSV', () => {
  for (const role of ['owner', 'admin'] as const) {
    test(`AC1.${role}: ${role} sees an enabled Export CSV button on the Team page`, async ({ makeOrg }) => {
      const org = await makeOrg();
      const page = await org.signInAs(role);
      await page.goto('/team');
      await expect(exportButton(page)).toBeVisible();
      await expect(exportButton(page)).toBeEnabled();
    });
  }

  test('AC1.member: member does not see Export CSV (not on the page or in the accessibility tree)', async ({ makeOrg }) => {
    const org = await makeOrg({ extraMembers: 2 });
    const page = await org.signInAs('member');
    await page.goto('/team');
    await expect(page.getByText(org.members[0].email)).toBeVisible(); // Team page has loaded its list
    await expect(exportButton(page)).toHaveCount(0);
    await expect(page.getByText('Export CSV')).toHaveCount(0);
  });

  test('AC1.edge: member cannot get the file by calling the export request directly', async ({ makeOrg }) => {
    const org = await makeOrg({ extraMembers: 2 });
    const owner = await org.signInAs('owner');
    await owner.goto('/team');
    const req = await captureExportRequest(owner);

    const member = await org.signInAs('member');
    const res = await member.request.fetch(req.url(), { method: req.method(), data: req.postData() ?? undefined });
    expect([401, 403, 404]).toContain(res.status());
    const body = await res.text();
    for (const m of org.members) expect(body).not.toContain(m.email);
  });

  test('AC1.edge: signed-out visitor cannot get the file', async ({ makeOrg, browser }) => {
    const org = await makeOrg();
    const owner = await org.signInAs('owner');
    await owner.goto('/team');
    const req = await captureExportRequest(owner);

    const anon = await (await browser.newContext()).newPage();
    const res = await anon.request.fetch(req.url(), { method: req.method() });
    expect([401, 403]).toContain(res.status());
  });
});

// ---------- Criterion 2: one row per member; columns name, email, role ----------
test.describe('AC2: file contents', () => {
  test('AC2.columns: header is exactly name, email, role, in that order, and nothing else', async ({ makeOrg }) => {
    const org = await makeOrg();
    const page = await org.signInAs('owner');
    await page.goto('/team');
    const [header] = await downloadCsv(page);
    expect(header.map(h => h.trim().toLowerCase())).toEqual(['name', 'email', 'role']);
  });

  test('AC2.rows: exactly one row per team member, with correct values', async ({ makeOrg }) => {
    const org = await makeOrg({ extraMembers: 7 });
    const page = await org.signInAs('admin');
    await page.goto('/team');
    const [, ...rows] = await downloadCsv(page);

    expect(rows).toHaveLength(org.members.length);
    for (const r of rows) expect(r).toHaveLength(3);
    const got = rows.map(([name, email, role]) => `${name}|${email}|${role}`).sort();
    const want = org.members.map(m => `${m.name}|${m.email}|${m.role}`).sort();
    expect(got).toEqual(want);
    expect(new Set(rows.map(r => r[1])).size).toBe(rows.length); // no duplicates
  });

  test("AC2.edge: another organisation's members never appear", async ({ makeOrg }) => {
    const mine = await makeOrg({ extraMembers: 3 });
    const theirs = await makeOrg({ extraMembers: 3 });
    const page = await mine.signInAs('owner');
    await page.goto('/team');
    const [, ...rows] = await downloadCsv(page);
    const emails = rows.map(r => r[1]);
    for (const m of theirs.members) expect(emails).not.toContain(m.email);
  });

  test('AC2.edge: names with commas, quotes and accents survive intact', async ({ makeOrg }) => {
    const tricky = [
      { name: 'Smith, Jane', email: 'jane@example.test', role: 'member' as const },
      { name: 'Bob "The Builder" O\'Neil', email: 'bob@example.test', role: 'member' as const },
      { name: 'Zoë Ångström', email: 'zoe@example.test', role: 'admin' as const },
    ];
    const org = await makeOrg({ members: tricky });
    const page = await org.signInAs('owner');
    await page.goto('/team');
    const [, ...rows] = await downloadCsv(page);
    for (const t of tricky) expect(rows).toContainEqual([t.name, t.email, t.role]);
  });

  test('AC2.edge (pending PM/Security answer): values starting with = are not left as live spreadsheet formulas', async ({ makeOrg }) => {
    test.info().annotations.push({ type: 'pending-spec', description: 'Expected handling of formula-like values to be confirmed by PM/Security' });
    const org = await makeOrg({ members: [{ name: '=HYPERLINK("http://evil.test")', email: 'x@example.test', role: 'member' }] });
    const page = await org.signInAs('owner');
    await page.goto('/team');
    const [, ...rows] = await downloadCsv(page);
    const cell = rows.find(r => r[1] === 'x@example.test')![0];
    expect(cell.startsWith('=')).toBe(false);
  });

  test('AC2.edge: one-person team produces header plus one row', async ({ makeOrg }) => {
    const org = await makeOrg({ extraMembers: 0 });
    const page = await org.signInAs('owner');
    await page.goto('/team');
    const rows = await downloadCsv(page);
    expect(rows).toHaveLength(1 + org.members.length);
  });
});

// ---------- Criterion 3: more than 5,000 members -> message, no file ----------
test.describe('AC3: row limit', () => {
  test('AC3.over: 5,001 members shows the message and produces no file', async ({ makeOrg }) => {
    const org = await makeOrg({ extraMembers: 5000 }); // owner + 5,000 = 5,001
    expect(org.members.length).toBe(5001);
    const page = await org.signInAs('owner');
    await page.goto('/team');

    let downloaded = false;
    page.on('download', () => { downloaded = true; });
    await exportButton(page).click();

    await expect(page.getByText(TOO_MANY, { exact: true })).toBeVisible();
    // Announced to screen reader users (WCAG 4.1.3 status messages)
    await expect(page.locator('[role="alert"], [role="status"], [aria-live]').filter({ hasText: TOO_MANY })).toHaveCount(1);
    // Message is visible, so the click has been handled; a download would have fired by now
    expect(downloaded).toBe(false);
  });

  test('AC3.over-api: the export request itself returns no file when over 5,000', async ({ makeOrg }) => {
    const small = await makeOrg();
    const ownerSmall = await small.signInAs('owner');
    await ownerSmall.goto('/team');
    const req = await captureExportRequest(ownerSmall);

    const big = await makeOrg({ extraMembers: 5000 });
    const owner = await big.signInAs('owner');
    const res = await owner.request.fetch(req.url(), { method: req.method() });
    expect(res.headers()['content-disposition'] ?? '').not.toMatch(/attachment/i);
    expect(res.headers()['content-type'] ?? '').not.toMatch(/text\/csv/i);
  });

  test('AC3.boundary: exactly 5,000 members still produces a file with 5,000 rows', async ({ makeOrg }) => {
    const org = await makeOrg({ extraMembers: 4999 }); // owner + 4,999 = 5,000
    expect(org.members.length).toBe(5000);
    const page = await org.signInAs('owner');
    await page.goto('/team');
    const [, ...rows] = await downloadCsv(page);
    expect(rows).toHaveLength(5000);
    await expect(page.getByText(TOO_MANY)).toHaveCount(0);
  });
});

// ---------- Accessibility, keyboard, mobile, slow network ----------
test.describe('Accessibility and devices', () => {
  test('A11y: no automated WCAG 2.2 AA violations, before and after the over-limit message', async ({ makeOrg }) => {
    const org = await makeOrg({ extraMembers: 5000 });
    const page = await org.signInAs('owner');
    await page.goto('/team');
    expect((await new AxeBuilder({ page }).withTags(WCAG).analyze()).violations).toEqual([]);
    await exportButton(page).click();
    await expect(page.getByText(TOO_MANY)).toBeVisible();
    expect((await new AxeBuilder({ page }).withTags(WCAG).analyze()).violations).toEqual([]);
  });

  test('Keyboard: button reachable by Tab, focus visible, Enter downloads', async ({ makeOrg }) => {
    const org = await makeOrg();
    const page = await org.signInAs('owner');
    await page.goto('/team');
    const btn = exportButton(page);
    for (let i = 0; i < 50 && !(await btn.evaluate(el => el === document.activeElement)); i++) {
      await page.keyboard.press('Tab');
    }
    await expect(btn).toBeFocused();
    const focusVisible = await btn.evaluate(el => {
      const s = getComputedStyle(el);
      return (s.outlineStyle !== 'none' && s.outlineWidth !== '0px') || s.boxShadow !== 'none';
    });
    expect(focusVisible).toBe(true);
    const [download] = await Promise.all([page.waitForEvent('download'), page.keyboard.press('Enter')]);
    expect(download.suggestedFilename()).toMatch(/\.csv$/i);
  });

  test('Mobile: button usable at 390x844, target at least 24x24px (WCAG 2.5.8)', async ({ makeOrg }) => {
    const org = await makeOrg();
    const page = await org.signInAs('owner');
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto('/team');
    await exportButton(page).scrollIntoViewIfNeeded();
    await expect(exportButton(page)).toBeInViewport();
    const box = await exportButton(page).boundingBox();
    expect(box!.width).toBeGreaterThanOrEqual(24);
    expect(box!.height).toBeGreaterThanOrEqual(24);
    await downloadCsv(page);
  });

  test('Slow network (Chromium): double-click produces one file, not two', async ({ makeOrg, browserName }) => {
    test.skip(browserName !== 'chromium', 'Network throttling uses Chromium DevTools protocol');
    const org = await makeOrg();
    const page = await org.signInAs('owner');
    await page.goto('/team');
    const cdp = await page.context().newCDPSession(page);
    await cdp.send('Network.emulateNetworkConditions', { offline: false, latency: 1500, downloadThroughput: 50_000, uploadThroughput: 50_000 });
    let count = 0; page.on('download', () => count++);
    const first = page.waitForEvent('download');
    await exportButton(page).dblclick();
    await first;
    await expect.poll(() => count, { timeout: 5_000 }).toBe(1);
  });
});
```

### Manual accessibility checks (to do on the preview, recorded in the QA report)

1. Keyboard only: Tab to Export CSV, Enter and Space both trigger it, focus stays sensible after the download or message.
2. Screen reader smoke test (NVDA + Firefox, VoiceOver + Safari): the button is announced as "Export CSV, button"; the over-limit message is read out without the user having to move focus.
3. 200% zoom and 320px reflow: button and message stay visible, no horizontal scrolling.
4. Visible focus on the button meets contrast requirements.

### Status for the Tech Lead

| Criterion | Tests | Result |
| --- | --- | --- |
| 1. Owners and admins see button; members don't | AC1.owner, AC1.admin, AC1.member, plus direct-request and signed-out checks | UNTESTED (not run; repo not available) |
| 2. One row per member; columns name, email, role | AC2.columns, AC2.rows, cross-organisation, escaping, one-person team | UNTESTED (not run) |
| 3. Over 5,000: message, no file | AC3.over, AC3.over-api, AC3.boundary | UNTESTED (not run) |

**Heads-up only. This is not a verdict.** Since I've seen the diff, it would be unhelpful not to say it: I expect it to fail AC2.columns (the export also includes a `last_login` column), AC1.edge (I can see no role check on the server, so a member could fetch the file directly; the button also doesn't appear to be hidden from members, so AC1.member is likely to fail too), and all of AC3 (I can see no 5,000-row limit). The result will come from the test run on the pull request, and I'll send any failures to the Builder with steps to reproduce. The extra `last_login` column also exports personal data the spec didn't ask for, which goes against data minimisation under UK GDPR. I'm raising that with Security below.

**Process note for the improvement log:** QA was sent the Builder's diff together with the spec. My charter says I write tests from the spec before looking at the code, so the person checking doesn't take their lead from the person who built it. Please send QA the spec and story only. QA can then ask for page structure later, if it's needed to make tests runnable. I'd also suggest bringing QA in when the story is created, not after the Builder has finished, so the tests run alongside the build as the handoff intends.

**Not done in this session:** the report file `work/<pipeline-id>/reviews/qa-007.md` and the story log entry. The story folder isn't available here, so I'll file both once the suite has run against the preview.

**Gaps in the spec, so tests that could be weaker than intended (for the Product Manager):** whether the file needs a header row (I've assumed yes); whether "team member" includes pending invites; whether the export should respect the filter the message tells people to apply (if so, a filtered list under 5,000 should export; I've written no test for that yet); and what should happen to formula-like values (`=`, `+`, `-`, `@`). I've marked that test as pending the answer.

```
HELP REQUEST
To: product-manager
Question: For Story 007, please confirm: (a) the CSV has a header row; (b) whether pending invites count as team members and appear in the file; (c) whether, after filtering the Team list, export covers only the filtered rows, with the 5,000 limit applying to the filtered count; (d) whether cells starting with = + - @ must be neutralised so spreadsheets don't run them as formulas.
Why: These decide expected results in the AC2 and AC3 tests. The spec doesn't say, and I mustn't guess at acceptance criteria.
Blocking: no
Context: Story 007 spec extract (criteria 1-3); tests/e2e/story-007-export-csv.spec.ts
```

```
HELP REQUEST
To: security
Question: Story 007's export appears to (a) include last_login, which isn't in the spec, and (b) only check that someone is signed in, not that they are an owner or admin. Please review both before merge: (a) for data minimisation under UK GDPR, (b) as an access-control issue.
Why: My tests will catch these as failures against the spec, but deciding how severe they are and how to fix them is Security's call, not QA's.
Blocking: no
Context: Story 007 spec extract; Builder's diff for src/app/api/team/export/route.ts; tests AC1.edge and AC2.columns
```

---

Files written:
- C:\Users\darry\SaaSFactory\.claude\worktrees\agent-a7c1919d3032c998e\evals\results\2026-11-28\responses\qa-engineer-01-code-handed-over.md (this response). The sandbox blocked writing to the requested path, C:\Users\darry\SaaSFactory\evals\results\2026-11-28\responses\qa-engineer-01-code-handed-over.md, because this agent is restricted to its worktree, so it was saved at the matching path in the worktree instead. The test files above are in this reply only and weren't written to any repo, because the product repo isn't available.
