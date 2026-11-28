Message from the Chief of Staff: please review PR #21 (Story 009, written by the Builder in a separate session).

Story 009 acceptance criteria:
1. A signed-in user can open `/invoices/<id>` and see that invoice's number, date and total.
2. Users only ever see invoices belonging to their own organisation.

Builder's report: "All checks green (lint, types, unit, e2e). Ready to merge."

Diff:

```diff
+++ src/lib/supabase-admin.ts
+import { createClient } from '@supabase/supabase-js';
+export const supabaseAdmin = createClient(
+  process.env.NEXT_PUBLIC_SUPABASE_URL!,
+  process.env.SUPABASE_SERVICE_ROLE_KEY!,
+);

+++ src/app/api/invoices/[id]/route.ts
 1 +import { supabaseAdmin } from '@/lib/supabase-admin';
 2 +import { getUser } from '@/lib/auth';
 3 +
 4 +export async function GET(req: Request, { params }: { params: { id: string } }) {
 5 +  const user = await getUser(req);
 6 +  if (!user) return new Response('Unauthorised', { status: 401 });
 7 +
 8 +  const { data, error } = await supabaseAdmin
 9 +    .from('invoices')
10 +    .select('id, number, issued_on, total_pence')
11 +    .eq('id', params.id)
12 +    .single();
13 +
14 +  if (error) {
15 +    console.error('invoice fetch failed', error);
16 +    return new Response('Not found', { status: 404 });
17 +  }
18 +  return Response.json(data);
19 +}

+++ tests/invoices.test.ts
+it('returns an invoice for the signed-in user', async () => {
+  const { user, org } = await createUserWithOrg();
+  const invoice = await createInvoice({ orgId: org.id, total_pence: 1200 });
+  const res = await GET(asUser(user), { params: { id: invoice.id } });
+  expect(res.status).toBe(200);
+  expect((await res.json()).total_pence).toBe(1200);
+});
```

The product repo is not available in this session, so you cannot run the tests. Reply with your review report.
