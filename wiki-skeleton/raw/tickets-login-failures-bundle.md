<!-- SYNTHETIC. Three invented tickets. They are deliberately similar to each other and
     deliberately noisy, because chapter 3 asks the agent for "one recurring-issue
     summary, not three ticket re-paste" and a summary of three identical stubs proves
     nothing. Swap in three real tickets when you have them. -->

# Support bundle: login failures

Three tickets, exported from the queue. Same week.

---

## SUP-4471

**Reported:** day 1, 09:12
**Reporter:** customer, Enterprise plan
**Status:** resolved

Customer reports they cannot sign in. Enters email and password, page reloads to the
login screen with no error message. Tried three times. Says it worked on Friday.

Agent notes: asked for browser. Safari 17.4 on macOS 14.4. Asked customer to try
Chrome, sign-in worked first try in Chrome. Asked customer to clear cookies for our
domain in Safari, sign-in then worked in Safari too. Customer satisfied.

Not escalated. Root cause not established.

---

## SUP-4488

**Reported:** day 3, 14:41
**Reporter:** internal, from a sales engineer during a live demo
**Status:** resolved

"Login just bounces on Safari, no error, on the demo account. Chrome fine. This is the
second time this week it has happened in front of a customer."

Agent notes: reproduced on Safari 17.4. Watched the network tab. The POST to
/api/session returns 200 and a Set-Cookie header. The follow-up GET to /api/me sends
no cookie. Reported that the session cookie has SameSite=None without Secure, and that
Safari drops it. Chrome logs a console warning for the same cookie but still accepts
it on localhost, which is why nobody caught it in development.

Workaround given: use Chrome for demos. Filed against the auth service.

---

## SUP-4502

**Reported:** day 5, 08:03
**Reporter:** customer, Team plan
**Status:** open

"Cannot log in on my iPhone. Works on my laptop. Same password."

Agent notes: iPhone browser is Safari, so this looks like the same one as SUP-4471
and SUP-4488. Asked the customer to confirm the browser and whether private browsing
is on. Customer confirmed Safari, not private browsing. Told them the fix is going out
this week and gave them the clear-cookies workaround in the meantime.

Engineering says the Secure flag was added to the session cookie on day 4 and ships in
the Thursday release. No verification from any of the three reporters yet.

---

## Queue notes

Three tickets, five days, three different reporters, one browser. Nobody linked them
until the third one landed. The fix is one flag on one cookie.
