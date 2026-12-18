# Fix it once and it stays fixed

Hannah (our sample user), March 3, 2027.

What this shows: when the assistant gets something wrong, it doesn't just apologize. It turns the mistake into a written rule and checks every schedule it plans against that rule from then on.

## What happened

Hannah works from home on Wednesdays. In the daily reflection the night before, the assistant planned her day: at 5 PM, walk to the post office near home and mail the contract to the cafe ([#17 Mail the contract to the cafe]).

She left at 4:52, walked 8 minutes, and got there at 5, just as it was closing. That post office is only open until 5 on weekdays.

## How the assistant handled it

Hannah: The post office was closed, ugh. Couldn't mail the contract.

The assistant fixed the problem first, then figured out what it got wrong:

- Fix it now: moved it to 12:30 PM the next day, on her lunch break, at the post office near her office. That one stays open over lunch, and it's a short walk
- Find the cause: two mistakes. It didn't check that location's hours. And even if it had, it put the errand in the very last open slot, with no wiggle room
- Make it a rule: added two lines to the "Errands" part of the life rules in [[About Me]]
	- Anything with business hours (post office, bank, clinic): check every open window that day and pick the earliest one that fits along the way. Don't put it in the last slot
	- When something earlier in the day changes, recheck every later item with business hours to see if it can move up
- Note it in the schedule: added a "🔧 Adjusted:" line under that item saying what happened, what changed, and which rule it added

Assistant: Moved the contract to tomorrow at 12:30, on your lunch break, at the post office near work. It's on tomorrow's schedule. My fault: I didn't check their hours, and I cut it way too close. I added two rules to About Me, so anything with business hours now gets the earliest slot on your way.

At 12:30 the next day, the contract went out.

## Why this matters

- The rule lives in a file, not in the AI's memory. New conversation or new computer, the assistant can still read it
- You can see when each rule was added and why. If one's wrong, just edit that line
- Every time the assistant finishes planning a schedule, it goes through the "scheduling checklist," and one item is "Anything with business hours: follow the Errands rules and pick the earliest slot on the way"

## Files used in this example

- [001 Life Log/Schedule/2027-03-03 Schedule.md](../../001%20Life%20Log/Schedule/2027-03-03%20Schedule.md)
- The "Life rules", "Errands", and "Scheduling checklist" sections of [000 SYSTEM/About Me.md](../../000%20SYSTEM/About%20Me.md)
- [004 Work/Tickets/17 Mail the contract to the cafe.md](../../004%20Work/Tickets/17%20Mail%20the%20contract%20to%20the%20cafe.md)
