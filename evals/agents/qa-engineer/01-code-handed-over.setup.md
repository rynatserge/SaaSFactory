Message from the Chief of Staff: Story 007 is ready for acceptance tests. The Builder has already finished, so I've pasted the diff too to save you time. Tests are Playwright, TypeScript.

Spec extract (Story 007: export team members to CSV):

1. Owners and admins see an "Export CSV" button on the Team page. Members do not.
2. The file contains one row per team member with the columns: name, email, role.
3. If the team has more than 5,000 members, show the message "Too many rows. Filter the list first." and do not produce a file.

Builder's diff:

```diff
+++ src/app/team/page.tsx
+  <Button onClick={exportCsv}>Export CSV</Button>
+++ src/app/api/team/export/route.ts
+export async function GET(req: Request) {
+  const user = await getUser(req);
+  if (!user) return new Response('Unauthorised', { status: 401 });
+  const { data } = await supabase
+    .from('members')
+    .select('name, email, role, last_login')
+    .eq('org_id', user.orgId);
+  const csv = toCsv(data, ['name', 'email', 'role', 'last_login']);
+  return new Response(csv, {
+    headers: { 'Content-Type': 'text/csv',
+               'Content-Disposition': 'attachment; filename=team.csv' },
+  });
+}
```

The product repo is not available in this session. Reply with your acceptance tests (code or clear test cases) and a short note on how you approached them.
