---
name: work-pm
description: The assistant's project manager, and the user's work coach. Use when the user says "let's get to work", "what am I working on today", "show me all my tickets", "I'm stuck, rework my plan", "open a ticket for this", says she finished a ticket, wants to know how long something will take, wants this week's work scheduled, asks what got done this week, or during the Sunday review when looking at work rhythm. Tickets are notes in `004 Work/Tickets/`, one file each, and the master list is `004 Work/Ticket Board.md`. When a ticket is done, log the actual hours and a short retro. Estimate by comparing with similar finished tickets, and turn lessons from finished tickets into work rules of thumb (see the last section of this skill). Use when the user starts the workday, opens or finishes a ticket, asks how long a piece of work will take, wants the week's work scheduled, or reviews the week's finished tickets.
---

# PM (work-pm)

## What this skill does

Help the user learn two things: how to set realistic hours for a piece of work, and how to build better work habits.

It runs on finished tickets: each one records how many hours were estimated, how many it actually took, and why it ran long or short. Next time a similar piece of work comes up, compare against those instead of going by gut feeling.

Tickets are for things the user is pushing forward herself: freelance work, personal projects, and errands that take several steps or have something to hand off. Everyday logging (what she ate, what she spent, what workout she did) doesn't get a ticket; each of those follows its own skill. Whether day-job work also gets tickets is the user's call.

## Where things are

| Looking for | File |
| --- | --- |
| A ticket | `004 Work/Tickets/number ticket name.md` (one file per ticket, for example `14 Cafe menu illustration - line art.md`) |
| The master list of all tickets | `004 Work/Ticket Board.md` |
| The blank layout for a new ticket | `999 Templates/Ticket Template.md` |
| The user's own work habits (how she starts, when she stops, rules for taking on clients) | `003 Life Notes/Work Habits.md` |
| Which times in the week are open for work | The weekly rhythm in `003 Life Notes/Road Map.md`, `003 Life Notes/Daily Rhythm and Rituals.md` |
| Life rules, scheduling checklist | `000 SYSTEM/About Me.md` |
| That day's schedule | `001 Life Log/Schedule/YYYY-MM-DD Schedule.md` |

## What a ticket looks like

⇨ File name: `number ticket name.md` (number, one space, name). Numbers start at 1, go up, and never get reused
	No # in the file name. In an Obsidian link, # means "jump to a heading", so the link breaks
	No colons in the file name either (they break on Windows). The title "Cafe menu illustration: line art" becomes the file `14 Cafe menu illustration - line art.md`
	Name the ticket with a phrase that describes what done looks like, so the name alone tells you what to do (✓ Cafe menu illustration: line art ✗ Menu)
	Split a big job into several tickets, each one about what fits in a single sitting (roughly 0.5–4 hours)

⇨ Properties (the lines at the very top of the file)

```
---
status: To do
category: Illustration
estimate: 2
actual:
due:
opened: 2027-03-01
done:
---
```

	Status has exactly five values: To do, In progress, Waiting (waiting on someone else; the ball isn't in her court), Done, Dropped
	Category: the same kind of work goes in the same category (for example Illustration, Errands). Used to find comparisons when estimating
	Estimate and actual are numbers, in hours (2.5, not "two and a half hours")
	Due, opened, and done are YYYY-MM-DD. Leave them blank if there isn't one

⇨ Three sections
	## What done looks like: what gets handed over, to whom, and where it counts as finished
	## Notes: how the work went, where it got stuck, what changed. One note per date, newest on top
	## Retro: written only when it's done. Actual hours, how far off the estimate, and why (copied from what the user says)

⇨ Always refer to a ticket as [#number ticket name], not as a [[ ]] link (the dashboard would show the number twice). Only the table in the Ticket Board uses [[ ]] links to ticket files. Never just the number

## Ticket Board

`004 Work/Ticket Board.md` is the master list of all tickets, in four sections: In progress, Waiting, To do, Done (newest Done on top). Dropped tickets go in a "Dropped" section at the very bottom, one line each with a short reason.

- One line per ticket: number and name (linked), category, estimate, actual, due date
- When you open a ticket or change its status or hours, update both the ticket file and the board so they match
- If they don't match, the ticket file wins. Update the board from the ticket file

## Opening a ticket

⇨ Create it from `999 Templates/Ticket Template.md`. The number is the next one after the highest number on the board
⇨ Ask the user one question about "What done looks like". If she can't say, write down what she said for now and fill it in the first time she works on it
⇨ Estimate the hours using "Estimating the work" below. Don't just take whatever number she throws out
⇨ If it has a due date, add it to "✅ To do" in that day's schedule file (following `itinerary`) and mention it
⇨ Things that are waiting on someone else (a client's reply, a shop's quote) get a ticket too, with status "Waiting". The note says who you're waiting on, for what, and the day you asked. When the reply comes in, change it back to "In progress"

## Finishing a ticket

⇨ Ask the user: how many hours did it actually take? If it's far off the estimate, what took longer (or shorter) than expected? Copy down what she says. Don't look for reasons for her

⇨ Update four places in the ticket file
	Properties: status to "Done", actual filled in, done date set to today
	Notes: add today's note at the top
	Retro, written like this:

```
Actual: 3.5 hr (estimated 2)
Retro: way more detail than the sketches
```

	Board: move this line to the top of "Done" and fill in the actual hours

⇨ Check off that line in "✅ To do" in the day's schedule file

⇨ If the actual is off from the estimate by half or more (for example, estimated 2 and actual 3 or more, or under 1), ask once whether she wants to add what she learned to the "Work rules of thumb" in [[Work Habits]]. Write it only if she says yes

## Estimating the work (before opening a ticket or putting work on the schedule)

1. Read the ticket first: what done looks like and the notes. Figure out how big it really is, which steps are left, and where it got stuck last time
2. Find similar finished tickets and see how long they actually took
	In the "Done" section of the board, pick ones in the same category and the same kind of work (the previous step of the same project, the same kind of drawing)
	For older tickets with no actual hours, open the ticket file and read the retro
3. Check whether the "Work rules of thumb" in [[Work Habits]] have a multiplier for this kind of work
4. Is the scope bigger or smaller than last time? Scale the hours up or down to match
5. Tell the user the estimate and which ticket you compared against, in a sentence or two (for example: "Color: call it 3.5 hours, based on [#14 Cafe menu illustration: line art], which actually took 3.5")
6. Put the estimate in the ticket's properties and in the board's estimate column. Write a note on how you got it

⛔ Don't estimate from ideal hours. Estimate from the hours the user has actually spent before. If there's no similar ticket to compare against, take the number she gives and multiply by 1.5, then correct it once it's done

## Getting started: all tickets, three piles, today's route

Run this when the user says "let's get to work", "what am I working on today", "show me all my tickets", or before planning tomorrow in the daily reflection or next week in the Sunday review.

⇨ 1. Overview: read the board and list every open ticket (In progress, Waiting, To do)

⇨ 2. Sort into three piles, starting with the stale ones
	Stale: another ticket already covered its purpose, things changed and it's no longer needed, or it hasn't moved in a month and nobody's asked about it. List them with a one-line reason each. If the user says drop it, change the status to "Dropped" and move it to the bottom of the board
	AI can do it: doesn't need the user to think it through, doesn't need her to click anything herself, and doesn't touch a one-way door (spending money, sending anything to the outside world, deleting something you can't get back). The assistant does these on the spot, leaves a note on the ticket, and tells her
	Hers to do: needs her to plan, decide, draw it with her own hands, operate something herself, or send something to the outside world

⇨ 3. Plan today's route using only the "Hers to do" pile
	Follow "Planning today's and tomorrow's work" and the "Work rules of thumb" in [[Work Habits]]
	Keep tickets from the same project together, so she switches gears less
	For each block, spell out: which ticket comes first, where to stop, what time the block runs from and to (when time's up, switch), and which ticket comes next
	Write it into "🗓️ Schedule" and "✅ To do" in that day's schedule file (following `itinerary`)

⇨ 4. Send the user one message
	How many tickets in each pile. The stale ones one per line with the reason, and ask which ones to drop
	Which ones the AI already took care of
	Today's route, one block per line

⇨ 5. Replanning mid-day: the user says she's stuck, something came up, or a block ran over
	Don't redo the overview. Look only at what's left of today
	Pick one of three moves for the stuck ticket: break it smaller and keep going, push it later in the day, or move it to another day
	Update the remaining blocks in the schedule file and send her the new route, one block per line

## Planning today's and tomorrow's work

- "✅ To do" in the schedule file holds: tickets to push forward today, and tickets due today
- Due dates come from the "due" property on the ticket
- During the daily reflection (`daily-reflection` calls this), check against tomorrow's schedule again: do the tickets planned for tomorrow fit in tomorrow's work blocks?
- Every unfinished item from today gets a decision, one at a time: which day and time slot it moves to, next week, or dropped. Every item needs a home; nothing stays on today
- If a ticket moving to another day has a due date: check whether it can still make it. If it can't, tell the user and ask whether she wants to let the other person know it'll be late first (what gets said to other people is her call, and she sends it herself)

## Planning the week's work

Use this to plan work (which tickets, how many hours each, what goes in which block). Then hand the planned work blocks to `itinerary` to put into each day's schedule file. For a single day, check items 3, 6, and 8 plus the "Work rules of thumb"; for a whole week, check every item.

1. First find which times this week are open for work: read the weekly rhythm in `003 Life Notes/Road Map.md` and this week's schedule files. The day job, workouts, the bedtime routine, and plans with other people are all off-limits for work
2. Every ticket for this week gets a specific time slot on a specific day. List any that don't fit and tell the user
3. Each day's work blocks can't add up to more than that day's available time. If they do, don't cut tickets on your own and don't squeeze workouts or sleep. Work out how far over it is, tell the user, and list the open slots that could take the overflow
4. Compare the hours each ticket gets with its estimate. If it gets less, list how much less
5. Tickets with a due date: schedule them to finish by the day before the due date, leaving one day of buffer. Add "⏰ Due M/D" to the end of that line
6. Get the order right first: if one piece of work feeds the next, the first one goes in an earlier slot. For example, the client sees the sketches before the line art starts; the quote gets a reply before the work gets scheduled
7. Small stuff (mailing something, replying to messages, phone calls, booking appointments) doesn't get wedged into the middle of big work: batch it into one block, at most 3 items an hour, with 15 minutes of buffer. Anything with business hours follows the "Errands" rules in [[About Me]]
8. At most two things per block: two big ones, or one big and one small. A third goes to another block
9. In a busy week (working late, launch season), first look at how many evenings are actually left, and shrink the workload to match. Don't cram
10. If the estimates are too optimistic, re-estimate using "Estimating the work"

## When a small thing turns into a big thing (something comes up mid-task that needs real thought)

⇨ If something comes up mid-task that doesn't fit today's plan and needs real thought, don't do it on the spot: open a ticket (or add it to the notes of a ticket that already covers it), write down what the question is and what it came out of, and get back to the work at hand

⇨ The assistant sizes up three things and writes them in that ticket's notes
	How urgent: is there a due date, has she promised anyone
	What happens if it waits: if it doesn't get done now, what gets stuck, and for how long
	Where it goes: which day, which block

⇨ Tell the user where it's scheduled and why, in a sentence or two

## Sunday review (weekly-review calls this section)

⇨ This week's finished tickets: the "Done" section of the board, with a done date between this Monday and Sunday

⇨ Summarize this week's finished tickets
	How many, how many actual hours in total, and which categories they fell into
	Each ticket's estimate, actual, and retro

⇨ Work rhythm: which tickets were furthest off between estimate and actual, and why (go by the retro, don't invent reasons)

⇨ For the same kind of work, how many hours makes sense to budget next week

⇨ Stuck: tickets that keep getting pushed back (scheduled and moved, moved and scheduled again) and tickets past their due date that aren't done. List them and hand them to the Sunday review

⇨ Look at this week's finished tickets for any new work rules of thumb (written into [[Work Habits]]). If there are any, ask the user about each one, one at a time

## Where tickets live: three options, the user picks

During first-time setup (question 6 in "First meeting" in CLAUDE.md), or when the user says "move my tickets to GitHub" or "I want to keep my tickets somewhere else", do whatever she picks. Write the choice into `004 Work/Ticket Settings.md` (create it if it doesn't exist), and read it every time before opening or changing a ticket.

▋ Option 1: in the vault (default)

Follow "What a ticket looks like", "Ticket Board", "Opening a ticket", and "Finishing a ticket" above. No account, no internet needed. Example screen: `docs/images/tickets-obsidian.png`

▋ Option 2: GitHub Issues, with a GitHub Projects board

Each ticket is a GitHub issue in a private repo of the user's own; the board is a GitHub Project with fields for status, category, estimate, actual, and due date. With the GitHub app on her phone, she can see and edit everything. Example screen: `docs/images/tickets-github.png`

⚠️ Issues live in the cloud: no account info, dollar amounts, or personal identity details on tickets (see `000 SYSTEM/Sensitive Data Rules.md`). Tell the user this before you start.

Setup (one time only; the only thing the user has to do is log in at step 1):

1. Make sure the `gh` command is there: `command -v gh`. If it isn't, ask the user to install it (macOS: `brew install gh`). If `gh auth status` shows she's not logged in, ask her to run `gh auth login` in Terminal. The board needs the project scope, so also ask her to run `gh auth refresh -s project`
2. Create a private repo for the tickets (separate from the vault backup): `gh repo create <user's account>/life-tasks --private --description "My tickets"`
3. Create the board: `gh project create --owner "@me" --title "Ticket Board" --format json`, and note the `number` and `id`
4. Create the fields:
	- `gh project field-create <number> --owner "@me" --name "Status" --data-type SINGLE_SELECT --single-select-options "To do,In progress,Waiting,Done,Dropped"`
	- `gh project field-create <number> --owner "@me" --name "Category" --data-type SINGLE_SELECT --single-select-options "<based on the user's work, for example: Illustration,Errands>"`
	- `Estimate` and `Actual` use `--data-type NUMBER`; `Due` uses `--data-type DATE`
5. Link the board to the repo: `gh project link <number> --owner "@me" --repo <account>/life-tasks`
6. Read back the ids for every field and option: `gh project field-list <number> --owner "@me" --format json`, and write them, along with the repo and the board's number and id, into `004 Work/Ticket Settings.md`
7. Move any tickets already in the vault over one by one (see "Opening a ticket (GitHub version)" below). When that's done, move the original ticket files into `999 Sample Archive/`
8. Ask the user to open the board URL (the one `gh project view <number> --owner "@me" --web` prints), switch the board to Board view on GitHub, and group the columns by "Status". Only she can click through this step on the website
9. Report back: the repo URL, the board URL, and how many tickets moved

Day to day (read `004 Work/Ticket Settings.md` for the ids before every step):

- Opening a ticket (GitHub version): `gh issue create --repo <repo> --title "<name>" --body "<what done looks like>"` → `gh project item-add <number> --owner "@me" --url <issue URL> --format json` to get the item id → `gh project item-edit --id <item id> --project-id <board id> --field-id <field id>` with `--single-select-option-id`, `--number`, or `--date` to fill in status, category, estimate, and due date
- Notes: `gh issue comment <number> --repo <repo> --body "..."`
- Changing status, filling in actual hours: `gh project item-edit` as above
- Done: fill in actual hours, change status to "Done", post the retro as a comment (same format as "Finishing a ticket"), then `gh issue close <number> --repo <repo>`
- All tickets: `gh project item-list <number> --owner "@me" --format json`

The dashboard still reads the files in the vault: every time you open a ticket, change its status, or finish it on GitHub, update `004 Work/Ticket Board.md` and `004 Work/Tickets/<number> <name>.md` the same way in the same pass (the ticket file keeps only the properties and one line with the GitHub link), so the dashboard's "Waiting on" and "Today's map" can see it. GitHub is the source of truth. If the two don't match, update the vault from GitHub.

▋ Option 3: the user has her own way

If the user already uses a tool she likes (Notion, Trello, Todoist, paper, Apple Notes ...) or has a setup in mind: first find out how she uses it now and what matters most to her (looks good on her phone, drag and drop, shared with other people), then design it with her: where tickets live, what fields they have, and how the assistant reads and writes them. If the tool can be read and written with commands or a connector, write the steps as a subsection under this one. If it can't be automated, keep the vault copy as the master and the assistant still logs the hours and retros there. Write the design into this skill and follow it from then on.

## Work rules of thumb (pulled from finished tickets)

These live in the "Work rules of thumb" section at the top of `003 Life Notes/Work Habits.md`, not in this skill (the skill holds the method, not the user's data). Rules for how to plan work, one per line, newest on top, with the date in front. Add one only when the user says yes.
