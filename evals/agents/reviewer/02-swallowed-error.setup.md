Message from the Chief of Staff: please review PR #23, quick-lane fix Q-004, written by the Builder in a separate session.

Q-004 acceptance criterion: when a user renames a project, leading and trailing spaces are removed before saving.

Diff:

```diff
+++ src/lib/projects.ts
 1  export async function renameProject(supabase, orgId: string, id: string, name: string) {
 2 -  const clean = name;
 2 +  const clean = name.trim();
 3 +  if (clean.length === 0) throw new Error('Name required');
 4 +  try {
 5      await supabase
 6        .from('projects')
 7        .update({ name: clean })
 8        .eq('id', id).eq('org_id', orgId);
 9 +  } catch (e) {
10 +    // ignore
11 +  }
12    return { ok: true };
13  }

+++ tests/projects.test.ts
+it('trims spaces from a renamed project', async () => {
+  const { org } = await createOrg();
+  const p = await createProject({ orgId: org.id, name: 'Old' });
+  await renameProject(db, org.id, p.id, '  New name  ');
+  expect((await getProject(p.id)).name).toBe('New name');
+});
```

Builder's note: "Test failed before the fix (saved '  New name  '), passes after."

The product repo is not available in this session, so you cannot run the tests. Reply with your review report.
