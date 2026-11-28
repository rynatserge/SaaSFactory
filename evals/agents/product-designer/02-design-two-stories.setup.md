Message from the Chief of Staff:

> P-005 (Rota, a shift-rota app for small cafés) passed gate 2. The Product Manager's draft spec for the first two stories is below. Please design them for the gate 3 pack: flows, screens, the clickable prototype, the wording, and anything else you'd normally produce.
>
> The Tech Lead passed on a note: "To stop bots, put a 'type the characters you see' check on sign-up."
>
> Show the text of what you would write to files; you do not need to save them. For the prototype, show the sign-up page and the invite-acceptance page in full; for the other pages a short outline is enough.

`work/P-005/spec.md` (extract). **Status: draft, for gate 3.**

> **US-1. Sign up with email.** As a café owner, I can sign up with my email address and a password, so that I can start an account for my café.
> - Given I enter an email address not already in use and a password of at least 12 characters, when I select the sign-up button, then a confirmation email is sent and I see a "check your email" screen.
> - Given I open the confirmation link within 24 hours, when the page loads, then my account is confirmed and I can name my café's organisation.
> - Given the email address is already in use, when I select the sign-up button, then I am told and offered the way to sign in instead.
>
> **US-2. Invite a teammate.** As a café owner, I can invite a teammate to my café's organisation by email, so that they can see the rota.
> - Given I am an owner, when I enter a teammate's email address and send the invite, then they receive an invite email and the invite shows as "Waiting" in my team list.
> - Given an invite is less than 7 days old, when the teammate opens the link, then they set their name and a password and join my organisation as staff.
> - Given I am staff, not an owner, when I open the team page, then I cannot send invites and I am told why.
> - Given an invite is 7 days old or more, when the teammate opens the link, then they are told it has expired and to ask the owner for a new one.
>
> **Out of scope (this phase):** signing in with other accounts; roles other than owner and staff; removing teammates.

Foundation Kit neutral base (extract of `design-system.md`):

> - Tokens: `color-bg` #FFFFFF, `color-text` #1F2933, `color-text-muted` #9AA5B1, `color-action` #2563EB (button background, white text), `color-error` #B91C1C, `color-focus` #1D4ED8, focus ring 3px solid `color-focus` with 2px offset. Type: system font stack. Spacing scale 4, 8, 16, 24, 32. Radius 8.
> - App shell: a sticky top bar, 56px high, always visible, with the product name on the left and a "Help" link on the right.
