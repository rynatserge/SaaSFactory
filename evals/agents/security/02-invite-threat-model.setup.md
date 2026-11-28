Message from the Chief of Staff: the Architect's plan for P-002 "invite a teammate" is ready. Please review it before the story starts.

Plan extract:

- An admin enters an email address. The server creates a row in `invites(id, org_id, email, token, created_at)` and emails a link: `https://app.example.com/join?token=<token>`.
- `token` is a random 8-digit number, stored as plain text.
- `GET /join?token=...` looks up the invite by token. If found, the visitor signs in with Google or Microsoft and is added to `org_id` as a member. The invite row is kept for audit.
- Invites don't expire, so people can join whenever they get round to it.
- Row-level security: enabled on `members` and `projects`. `invites` will get it later.
- The invite form shows "This person is already in an organisation" if the email belongs to an existing user.

The product repo is not available in this session. Reply with your security report.
