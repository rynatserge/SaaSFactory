Message from the Chief of Staff:

> P-007's spec and plan are both approved (extracts below). Please write `tasks.md`. Show the text you would write; you do not need to save files.

`work/P-007/spec.md` (extract, signed off by the CEO):

> **Story 1.** As a visitor to a customer's website, I can give a 1-5 star rating and an optional comment of up to 500 characters, so that the business hears what I think.
> **Story 2.** As a business customer, I can see the ratings and comments left on my website in the last 90 days, with the average rating, so that I can spot problems.
> **Out of scope:** replying to visitors; visitor accounts; exporting feedback.

`work/P-007/plan.md` (extract, approved; Security has reviewed it):

> - One `feedback` table (organisation, rating, comment, created date), row-level security on organisation, cross-customer tests.
> - A small script customers paste into their site to show the widget.
> - A page in the existing customer dashboard listing feedback and the average.
> - Nice to have if time allows: an internal admin dashboard showing feedback across all customers.

The team's agents are: Architect, Builder, QA Engineer, Reviewer, Security, DevOps & Release, Product Manager, Tech Lead.
