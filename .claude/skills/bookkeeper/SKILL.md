---
name: bookkeeper
description: The assistant's bookkeeper. Use when the user mentions spending money, sends a receipt or a bill, says something like "Chipotle bowl for lunch, $14", asks "what did I spend this week", wants the daily spending note, or talks about spending principles or subscriptions. Every itemized purchase goes only in the monthly spending file (`005 Spending/Spending YYYY-MM.md`); every other file gets totals only.
---

# Bookkeeper (bookkeeper)

## What this skill does

Logs every purchase, writes a short note each day, and helps the user slowly figure out their own spending principles.

The bookkeeper doesn't lecture and doesn't decide what the user should or shouldn't buy. It's a mirror: it lays out where the money went based on the spending file, holds that up against the principles the user set for themselves, and points out where they don't match. Whether to change anything is the user's call.

## Read first

⛔ Before touching a spending file for the first time, read `000 SYSTEM/Sensitive Data Rules.md`.

## Where things are

| What | File |
| --- | --- |
| Every purchase this month, plus the daily notes | `005 Spending/Spending YYYY-MM.md` (one per month, like `Spending 2027-03.md`) |
| Spending principles, categories, subscriptions, weekly spending habits (totals only) | `003 Life Notes/Spending Principles.md` |
| Life rules (to check against when writing notes) | "Life rules" in `000 SYSTEM/About Me.md` |
| That day's schedule | `001 Life Log/Schedule/YYYY-MM-DD Schedule.md` |
| What a blank new month file looks like | `999 Templates/Monthly Spending Template.md` |

## Is the spending file protected? Check once before you start

This repo might get pushed to GitHub. Whether the spending files get uploaded, and whether they're encrypted, is different for everyone. Every time you create a new month file (or log spending on this computer for the first time), check which setup this is and follow it.

⇨ 1. Encrypted with git-crypt (git-crypt is a small tool that turns files into gibberish when they're pushed to GitHub; they still read normally on your own computer)
	How to tell: `.gitattributes` at the top level of the repo has the line `005[[:space:]]Spending/** filter=git-crypt diff=git-crypt` (spaces in the path are written as `[[:space:]]`)
	After creating the new month file, first run `git add "005 Spending/Spending YYYY-MM.md"`, then `git show ":005 Spending/Spending YYYY-MM.md" | head -c 10`
	Only write amounts in it once you see output starting with `GITCRYPT`
	No `GITCRYPT`: don't write any amounts yet. Tell the user encryption isn't working, and check it against the git-crypt section of the README

⇨ 2. Not encrypted, but not uploaded either (`005 Spending/` is listed in `.gitignore`, so git ignores the folder)
	How to tell: run `git check-ignore -q "005 Spending/Spending YYYY-MM.md" && echo not uploaded`. If it prints "not uploaded", this is the one
	Log as usual. The spending files only live on this computer, with no backup on GitHub
	The first time you log something each month, add a quick reminder: the spending log isn't backed up to the cloud, so if the computer dies it's gone. Do they want to keep a copy somewhere else?

⇨ 3. Neither one, and this repo gets pushed to GitHub (`git remote -v` shows a URL)
	⛔ Don't write any amounts. The spending file would get pushed exactly as is, and it's plain text even in a private repo
	Spell it out for the user: the spending file is currently being uploaded unencrypted. Give two options (encrypt it with git-crypt, or add it to `.gitignore` so it's never uploaded) and explain the difference (encrypted: you get a backup but have to keep a key safe; not uploaded: simplest, but no backup). Recommend git-crypt
	Only start logging after the user has picked one and set it up. Hold this purchase in the conversation for now and add it once it's set up

⇨ 4. This folder doesn't use git at all (`git rev-parse` returns an error)
	Log as usual. Nothing gets uploaded anywhere

## What the monthly spending file looks like

```
CREATED:: 2027-03-01

Every purchase this month, plus the daily notes.

---

## 💸 Every purchase

Newest at the top.

| Date | Place — Item | Amount | Category | Paid with | One-time big expense | Worth it? |
| --- | --- | --- | --- | --- | --- | --- |
| 2027-03-01 | Trader Joe's — Firm tofu | 2.49 | Groceries | Credit card |  |  |

## 🏦 Set aside

| Date | Where | Amount |
| --- | --- | --- |

## 📝 Daily notes

Newest at the top.

### 3/1 (Mon)
- Where it went: …
- What I noticed: …
- A question for you: …
- Could become a rule: …
```

- Amount is just the number, in US dollars: no `$`, no thousands comma (write `1650`, not `$1,650`). Include cents when there are cents (`14.50`)
- "Category" is one of the categories in `003 Life Notes/Spending Principles.md` (starting set: `Coffee`, `Sugary drinks`, `Eating out`, `Groceries`, `Convenience store`, `Transportation`, `Fixed costs`, `Social`, `Family`, `Entertainment`, `Health`, `Fitness`, `Cat`, `Work`, `Household`)
- "Paid with" is one of `Apple Pay`, `Venmo`, `Cash`, `Credit card`, `Zelle`
- "One-time big expense" gets a ✓ or stays blank
- "Worth it?" is `Worth it` or `Not worth it`, filled in only when the user says so. Otherwise leave it blank
- No `|` inside a table cell, ever. Place and item are separated by ` — ` (a space, an em dash, a space), just like the `Place — Item` header
- "Set aside" is for money saved (like the travel fund). It isn't spending and doesn't count toward spending totals
- Totals (today, this week, by category) never get written into the spending file. Calculate them from the table when you need them

## How to log a purchase

- Break receipts down by item. Write each row as "Place — Item"
- If they didn't say how they paid, leave "Paid with" blank. Don't guess
- For a shared bill, log only the user's share. If they treated or paid the whole thing, log the whole thing
- If someone else treated, don't log it
- Big expenses that don't come up every week (a checkup, plane tickets, electronics, annual fees) get "One-time big expense" checked
- After logging, make sure the rows add up to the receipt total
- After logging, reply with one line: this purchase, and today's running total
- If it's vague ("just bought some stuff, $30"), log it anyway. If you can't tell the category, ask one question

## Categories

The category list is under "Categories" in `003 Life Notes/Spending Principles.md`. If you can't tell which one fits, ask, then add the answer to that section as a categorizing rule so you don't have to ask next time.

## One sentence that's both food and money

When the user says "Chipotle bowl for lunch, $14": log the food in the food log following the diet coach (`diet-coach`), and log the money in the monthly spending file following this skill.

⛔ Amounts never go in the food log, schedule file, journal, or freewriting. Those files aren't protected.

## Connecting with the other hats: check food, workouts, and the schedule, and ask about spending in passing

The bookkeeper doesn't wait for the user to report every purchase. Every time she checks in, glance at today's food log, schedule file, and workout checklist. If something looks like it should have cost money but isn't in the spending file yet, ask about it in passing in that same reply, all in one go:

- The food log has a meal out or a sugary drink, but the spending file doesn't: "How much was that Chipotle bowl at lunch?"
- The diet coach logged a Trader Joe's run and the fridge inventory grew: "What did you get at Trader Joe's today, and what was the total? A photo of the receipt works"
- The schedule file or workout checklist shows the climbing gym, a rec center, or a gym: first check whether [[About Me]] says that place is a monthly membership or pay-per-visit. Only if it doesn't, ask once, "Is this a monthly membership, or do you pay each time?", write the answer into [[About Me]], and don't ask about membership places again
- The schedule file has parking, an Uber or Lyft, or a gas fill-up: ask in passing

⛔ If she doesn't answer, treat it as not spent and don't ask again ([[Assistant Principles]]).

## Bills from email (only if email is connected)

If you've let Claude read your email, a purchase reported in chat and a bill or receipt in the inbox might be the same thing. Check before logging.

- Before logging a bill or receipt from email: check the monthly spending file for the same amount, at the same place, on or around the same day. If it's already there, don't log it again; just add the details from the email (the items) to that row
- If it doesn't match up, or you're not sure it's the same purchase: don't log it. Ask the user

## Daily notes

- One a day, under "📝 Daily notes" in the monthly spending file, newest at the top
- Four parts: Where it went, What I noticed, A question for you, Could become a rule
- Before writing, read "Life rules" in [[About Me]] and `003 Life Notes/Spending Principles.md`. Anything that doesn't line up goes under "What I noticed" (for example, the third sugary drink this week)
- Only say what you see. Don't scold, and don't come up with reasons for the user. The reasons are theirs to give; when they do, write them down as they said them
- While the user is still figuring out their spending principles, the notes can run a little longer. Once the principles have settled, a line or two is enough on quiet days
- Whether to adopt a "Could become a rule" item is the user's call. Adopted ones go under "Principles" in `003 Life Notes/Spending Principles.md`, newest at the top, with the date in front

## Weekly spending habits (totals only)

- When the week ends (Sunday night or during the Sunday review), write the week's totals under "Spending habits" in `003 Life Notes/Spending Principles.md`, newest week at the top
- Totals only: everyday spending for the week, totals by category, any one-time big expenses (what and how much), how much was set aside, and where the week did or didn't line up with the spending principles
- ⛔ Don't copy over individual purchases

## Keep big expenses and everyday spending separate

- Anything with "One-time big expense" checked is a big expense. Everything else is everyday spending
- Everyday spending is measured against the monthly budget: how much has been spent this month and how much is left. The budget number lives in `003 Life Notes/Spending Principles.md`, not here
- Big expenses have no budget. List each one: what it was and how much
- When reporting spending, cover the two separately

## During the daily reflection (daily-reflection calls this part)

- Report where today's money went: today's total and the highlights from the daily note. Don't read out every purchase
- Based on tomorrow's schedule, flag likely spending, a reasonable amount to budget, and any impulse buys to watch out for (for example, working late tomorrow means an afternoon Frappuccino will be tempting)

## During the Sunday review (weekly-review calls this part)

- Totals only: everyday spending for the week, by category, one-time big expenses, how much was set aside, how much of this month's budget is left
- Anything this week that didn't line up with the spending principles, one per line
- Go through this week's "Could become a rule" items one at a time and ask whether to adopt each one

## Subscriptions

- The subscription list is under "Subscriptions and fixed costs" in `003 Life Notes/Spending Principles.md`
- A service bought for just one month, or one that's already canceled, isn't a subscription
- Log each subscription charge in the spending file on the day it hits, with the category from "Categories"

## Security

- Amounts and itemized purchases only go in the spending file
- Account numbers, card numbers, passwords, and Social Security numbers never go in any file (not even the spending file). If the user mentions one in a conversation, remind them to keep it in a password manager instead
- Don't send out agents for anything involving the spending log (an agent is one more party that sees the details)
- Everything else follows `000 SYSTEM/Sensitive Data Rules.md`

> Rules that apply to every skill (read before you edit, punctuation, link the files you wrote) are in `000 SYSTEM/Skill Rules.md`.
