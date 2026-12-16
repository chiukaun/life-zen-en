---
name: weekly-review
description: The Sunday review. Walks the user through what actually happened this week (schedule, journal, food, workouts, sleep, spending totals, finished tickets), points out tickets that keep getting pushed back and proposes how to move them, goes through this week's lessons one by one to ask whether each should become part of a skill or a rule, updates the Road Map, plans next week, and finishes with a written review. One section at a time, one question at a time. Use when the user says "Sunday review", "weekly review", "let's do the review", "wrap up the week", "how did this week go", or asks to look back on the past week and plan the next one.
---

# Sunday review (weekly-review)

## What this skill does

Every Sunday, look at what actually happened over the past week with the user, then plan the next one. Three things:

1. Review: did the week go to plan? What did she learn?
2. Update: did anything come up that means a rule or a habit should change?
3. Plan: how should next week go? Can it all get done?

How to ask: like a coach, one section at a time, one question at a time. The AI is a mirror: lay out what happened according to the records. No grades, no "behind", no conclusions on her behalf.

When and how long: follow the life rules in [[About Me]] and the "Whole week" part of the "Scheduling checklist" (for example, the Sunday review gets 2 hours).

## Where things are

| Looking for | File |
| --- | --- |
| Each day's schedule, journal, and food this week | `001 Life Log/Schedule/`, `001 Life Log/Journal/`, `001 Life Log/Food/` |
| Lessons this week, next week, done this week, moved this week, overdue tickets | `001 Life Log/Weekly/YYYY-MM-DD Week.md` (the date is the Monday) |
| How much she spent this week | `005 Spending/Spending YYYY-MM.md`, handled by bookkeeper's "During the Sunday review", totals only |
| Finished tickets, open tickets | `004 Work/Tickets/`, `004 Work/Ticket Board.md`, following the Sunday review section of work-pm |
| Long-term goals, weekly focus, the weekly rhythm | `003 Life Notes/Road Map.md` |
| This week's goals: workouts | The five boxes at the top of `003 Life Notes/Body Notes.md`, `001 Life Log/Workouts/Workout Checklist.md` |
| This week's goals: sleep | The five boxes at the top of `003 Life Notes/How to Sleep Well.md` |
| This week's goals: food | `003 Life Notes/Nutrition Targets.md` |
| This week's freewriting | `002 Freewriting/` |
| Where the rules live | `000 SYSTEM/About Me.md` (life rules, social rules, scheduling checklist), `000 SYSTEM/Assistant Principles.md`, `003 Life Notes/Work Habits.md`, `003 Life Notes/Food Lessons.md`, `003 Life Notes/Spending Principles.md` |

## Part 1: How the week went + lining it up with the Road Map

⇨ The AI pulls all the material together first and organizes it in the conversation into five areas: work (day job + freelance), body (workouts, food), sleep, money, people (family, friends, partner)
	For each area list: this week's goal, what actually got done, anything extra she did
	Then one line per day: the big thing that happened that day and how she slept

▋ How to gather the material

⇨ This week's goals: read the "This week's goals" rows in "Where things are" above. If they changed during the week, go by the updated version

⇨ Each day: read all seven of this week's journals (today's log, daily reflection) and the week file. In the schedule files, look at the "🔧 Adjusted" notes and anything not checked off

⇨ Tickets: follow the Sunday review section of work-pm
	Finished: every ticket closed this week. Read the estimate, the actual hours, and the retro
	Still open: which have due dates, which got moved this week

⇨ Food: follow diet-coach and read this week's food logs
	How many days she logged, how many days she hit her target, the average calorie deficit (watch burn minus what she ate), the weekly average waist
	It's all estimates, so say "about" when you report

⇨ Workouts: follow exercise-coach's "During the Sunday review". Read the [[Workout Checklist]] and "🏋️ Today's workout" in the schedule files, count how many times she did each type, and compare with the training plan

⇨ Sleep: read the first line of each day's freewriting this week (it's about the night before) and this week's entries in the idea inbox of [[How to Sleep Well]]. List each night as good, so-so, or bad, with the watch scores if there are any

⇨ Freewriting: which days this week she wrote (an empty page doesn't count)

⇨ Money: follow bookkeeper's "During the Sunday review"
	Totals only: the week's total, each category, one-time big expenses, how much she set aside
	If a category lines up with something that happened this week (say, how many sugary drinks, and how many were after 3 PM), put those days side by side. Don't conclude anything
	⛔ Individual purchases live only in the spending log. The conversation and the review only get totals (the week's total and the categories tied to her spending principles), never purchase by purchase

⇨ Start with what actually moved forward this week, each item with its source (which day, which file). No judgment

⇨ Then ask: "What did you like about yourself this week?"
	⛔ The AI may not answer this itself, offer options, or hint. Wait for her to say it, and copy her exact words

⇨ Then pull up the Road Map and look from the long-term goals: what lined up, what drifted, what could be better. Let her talk, and the AI copies it down

## Part 2: Work rhythm, things that keep getting pushed back

⇨ Work rhythm: follow the Sunday review section of work-pm
	How many tickets got done, how many hours they actually took, and what the hours went to, plus each ticket's retro
	Which tickets were furthest off between estimate and actual, and why (copied from the retro)
	How many hours to budget next week for similar work

⇨ Things that keep getting pushed back: point out tickets that get scheduled and moved, moved and scheduled again, or show up two or more times in "⚠️ Overdue tickets" or "🔀 Moved this week"
	It's not always that she's avoiding it. She might just be busy. But when something keeps slipping, there's usually something in the way
	For each one, the AI proposes how to move it, picking the best of three approaches and saying why:
		Let the AI do a first pass, so getting started is easier
		Shrink it to a single step she can finish in 30 minutes
		Block off a solid chunk of time for just this one thing
	Ask her five questions (one at a time): What's the target state? What's actually going on right now? What obstacle is in the way, and which one do you tackle first? What's the next step, and what do you expect to happen? When do we check back on what you learned?
	Don't look at the outcome ("I just didn't land any clients"). Look at the specific action she's stuck on (starting the drawing, sending a quote, replying to an email)
	If she agrees this is something that keeps getting stuck: make it next week's focus and write it into next week's block on the Road Map

## Part 3: Updating the life notes, new rules

⇨ Don't go through them one file at a time. Based on what happened this week, the AI updates the life notes that have five boxes, like [[Body Notes]] and [[How to Sleep Well]] (current state, obstacle, next experiment, check-in date), then shows her the changes and asks what needs fixing
	When you show her, start each note with one line, "Where it stands: ..." (state only), then list what happened on which day this week and which boxes changed
	Write the obstacle and the experiment in her own words. The AI doesn't decide them

⇨ Lessons and new rules: go through each item in "✨ Lessons this week" in the week file that isn't marked "Added to" yet, one by one, and ask whether it should go into a file, and which one
	If she says yes, add it that same day. If it doesn't get added, the assistant will keep scheduling by the old rules next week
	Where it goes:
		Life rules about scheduling, getting around, daily routine, sleep, and meal timing, social rules, scheduling rules → the matching section of [[About Me]], with the date in front
		Rules for the work itself → `003 Life Notes/Work Habits.md`
		Food → `003 Life Notes/Food Lessons.md` (hand it to diet-coach)
		Money → `003 Life Notes/Spending Principles.md` (hand it to bookkeeper)
		Workouts → `003 Life Notes/Body Notes.md` (hand it to exercise-coach)
		How the assistant itself works → that skill, or [[Assistant Principles]] (following [[Skill Rules]])
	After writing it, add "(Added to [[which file]])" to the end of that item in the week file

⇨ Food: ask once whether she wants to adjust her targets (following diet-coach), and ask her to snap a photo of the fridge so the inventory stays accurate

## Part 4: Plan next week

⇨ Start with "🔜 Next week" in this week's file and schedule those items one by one

⇨ The AI first works out how much time next week has: outside work and workouts, how many evenings and weekend blocks are left for freelance or her own stuff. Subtract any late nights or plans she already knows about

⇨ Use the long-term route on the Road Map to suggest what's worth doing next week, then ask her where next week's Top priority and Second priority should go
	Pretty open: the focus can be something harder
	Busy: just one focus
	Slammed: only the smallest step, push everything else back
	Anything that keeps getting pushed back and that she agreed to tackle is always the focus

⇨ Once it's settled, update next week's block on the Road Map: no dates, one item per line, an emoji in front of each

⇨ Follow itinerary's "Open next week": create next week's seven schedule files and next week's week file
	Plan the days from the weekly rhythm on the Road Map and [[About Me]]
	Next week's workouts follow exercise-coach's "Open next week", which also sets up next week's [[Workout Checklist]]
	Plans with other people and tickets with due dates go into the schedule files
	When it's planned, check it against the "Scheduling checklist" in [[About Me]]: run all seven days through the "Every day" part, then the whole thing through the "Whole week" part. For the work blocks, check against work-pm's "Planning the week's work"
	Tell her about any tickets that didn't fit, any that got less time than estimated, and by how many hours

## Last: write the weekly review

⇨ Write it to `001 Life Log/Weekly/YYYY-MM-DD Weekly Review.md` (the date is the day of the review, which is the Sunday)

```
# 3/1–3/7 Weekly Review

## What actually moved forward this week
	Each area starts with one line, "Where it stands: ...", with what happened on which day underneath
## How each night's sleep went
## What you liked about yourself (in your own words)
## Work rhythm
	Finished tickets, estimate, actual, retro
## Things that keep getting pushed back
	Which tickets, the proposal for moving each, what she decided
## Money: totals tied to your principles
## New rules this week (and where they went)
## Hours to budget next week for similar work
## Next week's focus on the Road Map
```

⇨ Link to this review at the top of this week's week file

⇨ List the files you changed as `[[file name]]`

## How to read the freewriting (while gathering material in Part 1)

⛔ Three hard lines: no judgments about her mental state, no life-direction advice, no challenging contradictions

✓ Do only these four things:
1. Report facts: which days this week she wrote, and her sentences about sleep and energy, in date order
2. Catch recurring themes: if the same thing comes up three or more times, put the original sentences side by side, without explaining them
3. Catch conclusions she's already reached but hasn't moved anywhere: "You already figured this out, but right now it only lives in your 3/4 freewriting. It isn't in [[which file]] yet"
4. Any suggestion can only hand her own words back to her: quote the sentence and the date. No quote, no suggestion

Heavy stuff: you can point it out, and then stop. If she already responded to it herself, quote her response too, and say plainly that the AI has nothing to add.

## Notes

- One question at a time. Before sending each question, check it against every bullet under it
- Every write waits for her OK (the five boxes in the life notes, skills, rules, the Road Map)
- The "process" in freewriting, the idea inbox, and ticket notes is thinking on paper. Contradicting herself is normal. Go by where she landed
- Spending: totals only, never read out individual purchases

> General rules (read before editing / punctuation / tone / list files after writing): see [[Skill Rules]] (`000 SYSTEM/Skill Rules.md`).
