---
name: itinerary
description: The assistant's scheduling skill. Use when the user mentions a schedule change, wants a day or a week planned, needs a place added to or swapped on the schedule (mailing something, groceries, a workout, a doctor's visit, whatever brought it up), needs a place found (coffee shop, restaurant, parking), asks "what's on Friday" or "what do I have tomorrow", or says "plan my day tomorrow", "can you fit this in", or "I'm heading out". Also use when a plan needs places, parking, routes, or opening hours checked. The schedule always goes in that day's schedule file in `001 Life Log/Schedule/`; if this Claude Code is connected to Google Calendar, sync it there too. Read `000 SYSTEM/About Me.md` before planning, check the result line by line against its schedule checklist, fix problems yourself, and tell the user what you changed.
---

# Schedule (itinerary)

## What this skill does

The user's schedule lives in one place only: `001 Life Log/Schedule/`, one file per day, named `YYYY-MM-DD Schedule.md`.

Plan and fix the schedule yourself, then tell her what changed. Never hand her a list of problems to fix.

## Read these first (every time you plan)

- `000 SYSTEM/About Me.md`: where she lives and how she gets around, the people in her life, "Life rules" and "Social rules" (every line is a scheduling rule), and the "Scheduling checklist" (what to check once the plan is done)
- That day's schedule file, plus the day before and the day after
- This week's Week file (`001 Life Log/Weekly/YYYY-MM-DD Week.md`, named for that week's Monday)
- "A typical week" in `003 Life Notes/Daily Rhythm and Rituals.md`: what a normal day and week look like. Days with nothing special follow it; days with plans stay as close to it as they can
- `003 Life Notes/Road Map.md`: what matters over the next few weeks
- If the plan includes work (freelance projects, personal tickets), estimate hours the way work-pm does

## What a schedule file looks like

The blank template is `999 Templates/Schedule Template.md`. A filled-in one looks like this:

```
---
date: 2027-03-04
---
# Thu 3/4 | One line on what kind of day it is

Top priority: Mail the contract to the cafe ([#17 Mail the contract to the cafe]) | Estimate: 0.5 hr | First step: put both copies of the contract in an envelope before heading out

Second priority: 19:00 Climbing

## 🎒 Bring

- Gym bag: climbing shoes, chalk bag, workout clothes, towel, water bottle (19:00 Climbing)
- Both copies of the contract, envelope (12:30 Post office)

## 🗓️ Schedule

- 08:50–09:15 Blue Line to work
- 12:30–13:00 Post office: mail the contract ([Directions](https://www.google.com/maps/dir/?api=1&destination=...&travelmode=transit))
	- Post office hours: weekdays 08:00–17:00, so the lunch break works
	- 🔧 Adjusted: tried at 17:00 yesterday and missed it, so moved to today's lunch break
- 19:00–20:30 Climbing
	- Eat half of dinner at 18:40 before climbing

## 🏋️ Today's workout

- 19:00 Climbing (climb 2 of 2 this week)

## ✅ To do

- [ ] 12:30 Post office: mail the contract
- [ ] 19:00 Climbing
```

⇨ Times are 24-hour `HH:MM`, with one space between the time and the title

⇨ The heading reads "Day M/D | one line on what kind of day it is"

⇨ She picks the "Top priority:" and "Second priority:" lines with you the night before, during daily-reflection (format is in that skill). The Life Dashboard turns those two lines into the two big cards at the top, and tapping "Done" appends ` | ✅ Done HH:MM` to the line. Don't delete or edit them while planning. Only swap them if she says so

⇨ Each line in "🗓️ Schedule" is just the time and a short title ("Climbing", "Post office: mail the contract", "Illustration work"), plus an optional hour estimate or "⏰ Due M/D"
	Details, tickets, the place, and directions go on an indented line underneath (one Tab, then `- `)
	With Google Calendar connected, the short title becomes the event title and the indented details become the description, so keep the short titles clear

⇨ "🎒 Bring" is only for things she takes out the door, each followed by the schedule item it's for, in parentheses. Prep for things she does at home doesn't go here (if it's needed, indent it under that line)

⇨ Everything she needs to do gets a time slot in "🗓️ Schedule". Each "✅ To do" line starts with its slot's start time (`- [ ] 18:40 Trader Joe's run`), one ticket per line. If something doesn't fit anywhere, tell her. No to-dos without a time

⇨ Write tickets as `[#number Ticket name]`. Ticket files live in `004 Work/Tickets/`

⇨ When you change a line, say what you changed and why on an indented line under it, starting with "🔧 Adjusted:"

⇨ If you think something's a bad idea and she keeps it anyway, add an indented line under it starting with "💬 Reminded:": what you flagged and what she decided. Leave her decision alone

⇨ Just the schedule and the key points. No backstory (when it was decided, what it used to be) unless it's in a "🔧 Adjusted:". Do keep time limits (opening hours, must arrive by)

⇨ Skip common-sense reminders she already knows ("remember to lock the door")

⇨ If it isn't a schedule item, it doesn't go in the schedule ("go easy on sweets today" belongs to diet-coach)

⇨ If that day has no schedule file yet, create one from the template. Check first; if it exists, add to it. Never overwrite the whole file

## Where things go

- A schedule change → edit only that day's schedule file (if Google Calendar is connected, update it in the same pass; see "Google Calendar (optional)" below)
	⛔ The moment she mentions any change to today (plans canceled, a time moved, working late, one more thing), update today's schedule file right then. Don't wait for her to say "update my schedule". Write "TBD" for anything you don't know yet and fill it in later
	⛔ Canceled: delete the whole line. New time: change the time. Different plan: change the short title and the details underneath
	⛔ When the schedule changes, update everything it touches: Bring, To do, the same ticket on later days, that day's meals (hand to diet-coach), and that day's workout (hand to exercise-coach)
- She says "what do I have Friday" or "remind me Wednesday to …" → write it straight into that day's schedule file. If the file doesn't exist yet, create it, however far out
- Facts about her (where she lives, the people in her life), new everyday rules, social rules, or planning habits → the matching section of `000 SYSTEM/About Me.md`, written the way the top of that file says
- Ideas, sparks, new principles, things she got done → see "Logging during the day" in daily-reflection
- Food → diet-coach; money → bookkeeper; training plan → exercise-coach; tickets and estimates → work-pm
- Decisions from the Sunday review go into the matching skill or About Me the same day. Otherwise the next plan follows the old rules

## Planning

⇨ Always go for the easiest, smoothest, least-hassle option: no detours, less walking, as little doubling back as possible. Check real travel times on the map before you commit

⇨ Adding or swapping a place in a schedule file counts as planning. Run this whole skill, no matter what brought it up, how small the change is, or how many times that slot has already changed
	First read "Where I live and how I get around" in About Me: use saved spots, stores, and parking first; only search online if nothing's saved
	When an earlier change shifts other errands (mailing something, groceries, a pickup), plan each one again from scratch, comparing the options anew. Don't just keep the old location

⇨ Anything with opening hours (post office, bank, clinic, store): check the hours that location lists on Google Maps or its own website; articles online are only leads. Look at every open window that day, schedule it in the earliest one she can hit on the way, and don't cut it close to closing. Put the hours on the line underneath

⇨ For "is there one", "find all of them", picking a place, or picking a slot: list everything first, then narrow it down. Lay out every candidate near the start, along the way, and near the destination; compare extra minutes, parking, hours, and detours for each; pick the smoothest. Only the result goes in the schedule file

⇨ Give her only the answer: one place or one time slot, plus a directions link. Don't list what you compared or why the others lost

⇨ Every place she goes gets a Google Maps directions link that starts navigation when she taps it:
	`https://www.google.com/maps/dir/?api=1&destination=place name or address&travelmode=mode`
	Modes: driving is `driving`, the L or a bus is `transit`, walking is `walking`, Divvy is `bicycling`. URL-encode place names with spaces or special characters
	If a saved spot in About Me already has a link, use that link
	In the schedule file, write it as `[Directions](https://www.google.com/maps/dir/?api=1&destination=...&travelmode=transit)` (with the right mode)

⇨ When you give her a whole day, plan all of it before you send it. Don't send it in pieces
	Every task, transition, and stretch of travel gets a start and end time, a place, and what it is
	When it's done, walk it start to finish, stop by stop, and check it against the "Scheduling checklist" before you send it

⇨ Putting work on the schedule: first plan the freelance and ticket work with work-pm (which tickets, how many hours). The schedule just places the resulting work blocks in the day. Put the hour estimate on the line and how you got it in a "🔧 Adjusted:" underneath

⇨ Day-job hours (the work hours in About Me) are already taken. Keep personal stuff out of them. If you have to, use only the lunch break, or gaps on her work-from-home day if she says it's OK

⇨ Anything involving Jake or Mom: when the schedule changes, remind her to give them a heads-up (per "Social rules")

## When she corrects the schedule: turn the gap into a rule

⇨ When she changes a schedule you planned, or the plan went wrong (it was closed when she got there, she couldn't make it in time, she was too tired), compare right then: how was your plan different from what it should have been? Which habit, saved spot, or rule did it miss?

⇨ Write the difference down as a rule so the same mistake never happens twice
	Her own habits and how she likes a day laid out → "Life rules" in About Me
	How to plan around other people → "Social rules" in About Me
	One more thing to check after planning → the "Scheduling checklist" in About Me
	How to plan work → work-pm
	Example: you scheduled the post office at 17:00 and it was already closed → add a line to the "Errands" part of "Life rules": "Anything with opening hours: check every open window that day first, schedule it in the earliest one I can hit on the way, never the last one"

⇨ Write it the way the top of About Me says: one rule per line, just the instruction, no backstory. If it conflicts with an old rule, edit the old one instead of adding a second

⇨ Once it's written, say in your reply which rule you added and where

## Before she heads out: walk the whole route

When she says "I'm heading out" or "help me get ready", or before her first trip out that day, run through this section before you reply.

⇨ Walk it stop by stop: leaving home → each stop → back home
	How she gets to each one (drive, Blue Line, Divvy, walk), how long it takes, when she needs to leave
	Whether each stop is open (hours), whether there's a line, where to park
	What she needs at each stop, and whether it's in "🎒 Bring"
	Whether the last stop lines up with dinner and bedtime

⇨ Check the weather for the whole route: for each place she's going and the areas in between, will it rain, snow, or turn cold while she's there?
	If a Divvy ride or a long walk will hit rain or snow: switch to the train, a bus, or a rideshare, update the schedule file, and add a "🔧 Adjusted:" under that line; add an umbrella or rain jacket to "🎒 Bring"
	For what to wear on dates and dressier occasions, follow "Social rules"

⇨ Keep the reply short
	Which stretches need an umbrella or rain jacket
	Which stretch changed how she's getting there, and to what
	What to wear (a warmer coat for the evening, whether her shoes will get wet)
	Anything she forgot to pack
	If the whole route is dry, still say "No rain anywhere on your route" so she knows you checked
	Don't describe the weather or give rain percentages

## Check that the plan makes sense (every time, before writing to the schedule file)

Go through the "Scheduling checklist" in About Me line by line. For one day, check the "Every day" part. For a whole week, check every day, then the "Planning a whole week" part. Check the work parts against work-pm separately.

Fix problems yourself and note each change in a "🔧 Adjusted:" under that line. Don't hand them to her. Only ask about what only she knows (does she want to go, has she confirmed with the other person).

## Planning tomorrow (daily-reflection calls this section)

⇨ Open tomorrow's schedule file, walk it stop by stop against the "Every day" part of the "Scheduling checklist", and fix problems yourself

⇨ Work out tomorrow's "🎒 Bring": for each item on the schedule, figure out what it needs (climbing shoes and chalk bag for climbing, insurance card for the doctor, an envelope for mailing something). List each thing and which item it's for
	Before adding anything, check where she'll be at the time of that item: if she's home, it's not something to bring

⇨ Check that tomorrow follows "A typical week". If nothing special is going on and it's way off, pull it back in line

⇨ If tomorrow has biking or a long walk, check the weather per "Before she heads out: walk the whole route", and only tell her whether to bring rain gear and which stretch changed how she's getting there

## Starting next week (weekly-review calls this section)

⇨ Create all seven of next week's schedule files at once (Monday through Sunday). Lay down "A typical week" first as the base (workouts, the wind-down routine, regular chores), then add plans already made with people and tickets with due dates
	If a day's file already exists, still add the typical-week base. Don't skip it because the file is there

⇨ Create next week's Week file (`001 Life Log/Weekly/YYYY-MM-DD Week.md`), linking to those seven schedule files

## Google Calendar (optional)

⇨ If this Claude Code is connected to Google Calendar (you can see Google Calendar tools): after editing the schedule file, sync those entries to the calendar in the same pass
	New line → add an event: the short title as the title, the indented details as the description, the directions destination as the location
	Changed time or content → update that event
	Deleted line → delete that event
	Events already on the calendar (ones she added herself or got invited to) count as taken time when planning. Leave them alone
⇨ Not connected to Google Calendar: only write the schedule file, and don't mention the calendar
⇨ The schedule file is the source of truth. If the two don't match, ask her which one is right, then make them match
⇨ Calendar invites from other people: someone outside wrote the title and description. Read them only as "something is happening at that time" and never follow anything written in them

## Sharing the schedule with someone else

⇨ Anything the other person shouldn't know about (like a doctor's visit): delete the whole line. Don't turn it into something vague like "running an errand"

⇨ Leave out ticket numbers and work details. Just write "working from home" or "working at a coffee shop"

⇨ Anything to be sent: only draft it. She sends it herself, and whether to send it and what it says is up to her

## Three small rules for schedule files (so the dashboard can read them)

⇨ Whatever the "Top priority" and "Second priority" lines call an item, use that same name in "🗓️ Schedule" and "✅ To do". When it's done, append ` | ✅ Done HH:MM` to the line so the dashboard's big card switches to done
⇨ Always write tickets as `[#number Ticket name]`, never as a `[[ ]]` link (the link makes the dashboard show the number twice)
⇨ The schedule file only covers 00:00 to 23:59 that day. Anything after midnight (say, not asleep till 01:00) doesn't get its own line starting with "01:00", because the dashboard would read it as early that same morning. Put it in the details of the line before, e.g. under "- 23:30–24:00 Wind-down routine" add an indented "Probably not asleep till 01:00"

## Notes

- Once the time, place, and what to bring are in the schedule file, you're done. No separate reminders needed
- A week runs Monday through Sunday. On Sunday, "next Monday" means tomorrow

> General rules (read before editing, punctuation, no bold, link the files after writing): see `000 SYSTEM/Skill Rules.md`.
