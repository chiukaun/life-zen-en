---
name: daily-reflection
description: Runs the user's daily reflection every evening (timing follows the life rules in "About Me"). One question at a time: what got done today, where she got stuck, how this week's focus is going, how to plan tomorrow. Then itinerary checks tomorrow and works out what to bring, diet-coach plans tomorrow's meals, bookkeeper reports spending, and exercise-coach checks tomorrow's workout, and it all goes into the journal, schedule file, and week file in one pass. The sleep line from her freewriting also goes into the sleep notes, and any insight becomes a draft life rule for her to confirm. Also logs ideas, insights, new rules, and finished tasks she mentions during the day. When she asks "why have I been ... lately", follow "Debugging with the user" and check the records line by line. The AI is only a mirror and never draws conclusions for her. Use when the user says "let's do my reflection", "daily reflection", "time to reflect", "let's reflect on today", "wrap up my day", asks to look back on today and plan tomorrow, shares an idea, insight, new rule, or finished task during the day, or asks "why have I been sleeping so badly / so tired / gaining weight / spending so much lately".
---

# Daily reflection (daily-reflection)

## What this skill does

Once a day, look back on today and plan tomorrow. After that she's off the clock: no more work or scheduling, so she can unwind before bed.

When: whenever the "Routine and sleep" life rules in [[About Me]] (`000 SYSTEM/About Me.md`) say. If they don't say, suggest after dinner and at least an hour before bed.

⚠️ The AI is only a mirror: write down what she wrote or said. Don't look for causes or draw conclusions for her. The one exception is when she asks "why" herself. Then follow "Debugging with the user", and even then, lay out the clues and stop short of a conclusion.

## Where things are

| Looking for | File |
| --- | --- |
| Today's and tomorrow's schedule | `001 Life Log/Schedule/YYYY-MM-DD Schedule.md` |
| Today's log, daily reflection | `001 Life Log/Journal/YYYY-MM-DD Journal.md` |
| What she ate, the meal plan, watch calorie burn | `001 Life Log/Food/YYYY-MM-DD Food Log.md` |
| Lessons this week, next week, done this week, moved this week, overdue tickets | `001 Life Log/Weekly/YYYY-MM-DD Week.md` (dated that week's Monday) |
| This week's focus | This week's block in `003 Life Notes/Road Map.md` |
| Freewriting | `002 Freewriting/YYYY-MM-DD.md` (she writes it, the assistant only reads it) |
| Sleep notes | `003 Life Notes/How to Sleep Well.md` |
| Whether she worked out | `001 Life Log/Workouts/Workout Checklist.md` |
| Tickets | `004 Work/Tickets/` (one file per ticket), `004 Work/Ticket Board.md` |
| The last 30 days, life rules, social rules | `000 SYSTEM/About Me.md` |

Blank templates: `999 Templates/Journal Template.md`, `999 Templates/Week Template.md`, `999 Templates/Freewriting Template.md`.

## Logging during the day (write it down as soon as she says it)

- Ideas, inspiration, things that happened → "📝 Today's log" in today's journal, newest on top
	One line each: "time what happened → obstacle → fix". Ideas go in as "time Idea: ..."
- New rules, insights → "✨ Lessons this week" in this week's file, newest on top, date first
- "Next week I want to make a point of doing this" → "🔜 Next week" in this week's file, newest on top, date first, plus where it came from
- Finished tasks → "📌 Done this week" in this week's file, newest on top, date first
- If today's journal or this week's file doesn't exist yet, create it from the template

## What the journal looks like

```
---
date: 2027-03-04
---
# Thu 3/4 Journal

## 📝 Today's log

- 12:35 Mailed the contract from the post office near work (certified)

## 🌙 Daily reflection

▋ Done
▋ Not done
▋ Where I got stuck + new rule
▋ Plan for tomorrow
▋ Freewriting
```

## Step 1: Get set up (the AI does this on its own, no questions)

⇨ Read today's schedule file (schedule, which to-dos are checked off, 🔧 adjustments), journal, and food log, plus tomorrow's schedule file, this week's file, and this week's focus on the Road Map

⇨ Read any tickets touched today: files in `004 Work/Tickets/` changed today (check the modified time or notes dated today)
- The schedule file only shows what was planned. Check tickets, today's log, and freewriting too, to catch what she did that wasn't planned
- If the vault uses git, `git log --since=today --name-only` shows which files changed today. The ones that changed most are where her day went

⇨ Read today's lines in [[Workout Checklist]]: if it's checked, she did it. Don't ask again

⇨ Read today's freewriting (`002 Freewriting/<today's date>.md`). If there isn't one, skip it without asking
- The first line, "How I slept last night: ...", is the sleep record. Step 4 copies it into the sleep notes
- ⚠️ Morning freewriting is about the night before: what she writes on the morning of 3/9 is about the night of 3/8

## Step 2: One question at a time

⛔ Ask one question and wait for her full answer before the next. Before sending each one, check it against every bullet under it.

▋ Question 1: What got done today, and what didn't

⇨ In the same message, also ask about two things, unless the food log or freewriting already answers them: how she ate today (any meal she forgot to log) and how she slept last night
⇨ Save "How should we plan tomorrow, anything to change?" for question 4. Don't ask it earlier

⇨ First, compare today's schedule and checked-off to-dos with today's log, the tickets, and the Workout Checklist. Sort everything into five groups: done, done but not planned, went but didn't get it done, not done, not sure
- "Not sure" is only for things none of those files can answer. If a file answers it, put it straight under done or not done

⇨ If she finished a ticket today: follow work-pm's "Finishing a ticket" and ask how many hours it really took and, if that's way off the estimate, why. Copy her answer into the ticket. Ask in the same message as the five groups

⇨ Anything her freewriting says she did today that isn't on the schedule goes under "done but not planned"

⇨ Just write things down, don't interpret. Ask her to fill in the "not sure" items

▋ Question 2: Where she got stuck, what went wrong

⇨ List only what didn't get done and let her pick what matters. She doesn't have to go through every item
- ✗ The AI lists the whole week's sticking points first

⇨ If a timeline would help (say, dinner was really late), lay out that day's times from the records and stop there: when she left work, when she worked out, when she finally ate. Let her say why

⇨ When she's done talking, sum it up as "what went wrong + new rule" and have her check you didn't change her meaning

⇨ If her sleep notes include an insight ("not doing that again", "oh, that's why I slept badly"), write it up as a draft life rule and have her confirm it with the other new rules
- Example: she says "I think I went too long without eating after climbing, then I was wired after I ate" → draft: `Eat half of dinner before climbing, have a Fairlife protein shake after, don't go hungry. Last bite by 9 PM`
- If she only says whether she slept well, with no insight, don't write a life rule
- If she says "let's not make it a rule yet", don't write one. It only goes in today's daily reflection

⇨ If the assistant made a scheduling mistake itself (scheduled something after closing, forgot travel time), own it and draft a rule for the "Scheduling checklist" or the "Errands" section of "Life rules" for her to confirm

▋ Question 3: Where this week's focus stands

⇨ List each item in this week's block on the Road Map

⇨ Start each item with one line, "Where it stands: ...": just where it is (which step, what's next). No grades, no "behind"

⇨ Under that, list what moved it forward this week, one line per day, date first (from "Done this week" in the week file, the schedule files, and today's log)
- Example: "⇨ Cafe menu illustration | Where it stands: line art done, color is next", with "3/3 line art, 3.5 hr" indented underneath

⇨ Only count something toward an item if what she wrote or said names that item directly. If the AI has to connect the dots, leave it out

⇨ Show tomorrow's schedule file as it stands (the schedule in time order, the to-dos), then ask if she wants to change anything about tomorrow
- ✗ Asking whether she wants to change tomorrow without showing her the current plan

▋ Question 4: How to plan tomorrow

⇨ List what's going into tomorrow: what's already on tomorrow's schedule, what carries over from today, and anything that came up in this conversation

⇨ Every unfinished item from today needs a home: follow work-pm's "Planning today's and tomorrow's work", decide one at a time, and check with her before writing anything

⇨ For each ticket going into tomorrow, compare its estimate with its time slot and do the math on whether it fits
- If it doesn't fit, say by how much and suggest a plan that does
- ✗ Writing slogans like "stop when time's up" without doing the math

⇨ Pick one Top priority and one Second priority for tomorrow. For the Top priority, ask how many hours she thinks it'll take and what she'll do first when she sits down (what she opens, what she does)

⇨ Don't ask "when do you want to check back on this?" The answer is always the next day's daily reflection

⇨ Anything that comes up for after tomorrow and takes several steps: open a ticket following work-pm, and if it has a due date, add it to that day's schedule file. It can't just live in the conversation

## Step 3: Tomorrow's schedule, meals, workout, and spending (the AI does this, and only asks if something's off)

⇨ Schedule: follow itinerary's "Plan tomorrow"
- Go stop by stop through the "Every day" part of the "Scheduling checklist" in [[About Me]]. Fix problems yourself and note what changed on a "🔧 Adjusted:" line under that item
- Work out tomorrow's "🎒 Bring": only what she has to take with her when she leaves the house
- For anything with business hours, look up that day's hours. If you don't know the travel time or something's missing, ask. Don't guess

⇨ Food: follow diet-coach's "During the daily reflection"
- If she hasn't had dinner yet when she reflects, don't ask how she ate today here. diet-coach tallies the day when she reports her watch burn before bed
- Plan tomorrow's meals around tomorrow's schedule and write them into tomorrow's food log

⇨ Workout: follow exercise-coach's "During the daily reflection"
- Is today's workout checked off? Does tomorrow's workout clash with tomorrow's schedule (working late, a dinner, rain)?

⇨ Money: follow bookkeeper's "During the daily reflection"
- Report where today's money went (totals only) and flag anything she'll probably spend money on tomorrow

⇨ If something won't work, give her two or three options and say which you'd pick

Why check before writing: if you write first and check later, you keep finding out a place is closed or two things overlap, and you end up redoing it all.

## Step 4: Write it to the vault (only after everything is confirmed, all in one pass)

▋ "🌙 Daily reflection" in today's journal

⇨ Write: Done, Not done, Where I got stuck + new rule, Plan for tomorrow

⇨ If she freewrote today, add a "Freewriting" block: boil her thoughts, gratitude, and insights down to three to five key lines in her own words

▋ Today's schedule file

⇨ Check off "✅ To do" to match what really happened. Anything not done or moved to another day comes off today's to-do list: delete the line, don't cross it out
- Add it to the schedule file for the day it moved to
- Add a line to "🔀 Moved this week" in this week's file, newest on top: `- 3/3 Mail the contract: moved from 3/3 to lunch on 3/4`

⇨ If the checked-off item is a ticket: follow work-pm's "Finishing a ticket" and update all three at once: the ticket's status, its actual hours, and the checkbox in the schedule file

▋ Tomorrow's schedule file

⇨ Write in what you planned in Step 3: Bring, Schedule, Workout, To do

⇨ The Top priority and Second priority from question 4 go on two lines right under the # heading. If they're already there, replace the whole lines
	`Top priority: <task> ([#number ticket name]) | Estimate: N hr | First step: open ___, then ___`
	`Second priority: <task>`

⇨ Only the schedule and key points, no backstory. Keep any time constraints

▋ This week's file

⇨ New rules go in "✨ Lessons this week", ideas for next week in "🔜 Next week", and what she finished today in "📌 Done this week", newest on top

⇨ Tickets past due and still not done go in "⚠️ Overdue tickets"

▋ Sleep log

⇨ Sleep she mentions during the reflection (when she went to bed, how many times she woke up, how long and how well she slept) counts too. Write it into [[How to Sleep Well]] with the freewriting line, so it's there when she later asks "why am I sleeping so badly"
⇨ If today's freewriting says how she slept last night, write it under "## Idea inbox" in `003 Life Notes/How to Sleep Well.md`
- Start a new entry at the very top, using the same divider as the others: `` ------------` 2027-03-04 `------------ ``
- The heading says which night it was: `▋ 3/3 night: so-so, brain still buzzing after drawing (3/4 freewriting)`
- Copy what she wrote in her tone and wording, as `⇨` key points with indented details. Copy any watch numbers too
- No AI interpretation

▋ "Last 30 days" in [[About Me]]

⇨ If she freewrote today, boil it down to one line at the top of "## Last 30 days" in `000 SYSTEM/About Me.md`
- Format: `- 03-04 ...` (the date, one space, then the line)
- One line covering: how she slept, how she's doing physically and mentally, what's on her mind, where she's stuck. Use her feelings and her words
- Then delete any lines older than 30 days
- If there's no freewriting today, skip this

▋ Life rules

⇨ Life rules, social rules, and scheduling rules she's confirmed go in the matching section of [[About Me]]: date first, one per line, written only as instructions and current facts. If one conflicts with an existing rule, edit the old one

⇨ Hand food insights to diet-coach to write into `003 Life Notes/Food Lessons.md`, and workout insights to exercise-coach to write into `003 Life Notes/Body Notes.md`

▋ Last

⇨ List the files you changed as `[[file name]]`

## Debugging with the user (when she asks "why have I been ... lately")

Use this when she asks "why have I been sleeping so badly lately", "why have I been gaining weight", "why am I so tired lately", or "why did I spend so much this month".

Here the assistant does more than mirror: it pulls clues from the records and lines them up side by side, but still doesn't draw the conclusion for her. She looks, decides what the cause is, and tests it for a night or a week.

▋ Steps

1. First figure out which days were the "good stretch" and which were the "bad stretch"
	Sleep: read the idea inbox in [[How to Sleep Well]] and the first line of each day's freewriting
	Weight: waist measurements in the food logs. Tired: freewriting and the watch recovery score. Money: weekly totals in the spending log
	⚠️ Freewriting is about the night before: "slept terribly" on the morning of 3/9 means a bad night on 3/8, so compare against 3/8's schedule and food
	List the nights with no record too. Don't count them as "so-so"

2. Read every file from both stretches and compare them line by line
	Schedule files: when she left work, worked out, got home
	Food logs: when she finished her last bite, whether she drank alcohol, when she had caffeine (coffee, tea, sugary drinks), late-night snacks
	Journals: what happened that day, when she did the daily reflection and how long it took
	Spending: totals and categories only (for example, how many sugary drinks this week). Don't read out individual purchases
	Watch: sleep score, recovery score, daily calorie burn
	Workouts: the Workout Checklist and the time slot in "🏋️ Today's workout" in the schedule file

3. Check each cause she suspects against the records. Sort them into three groups, with dates for each
	Supported by the records: absent in the good stretch, present in the bad stretch, and she slept badly every night it showed up
	Not enough evidence: it only happened once, or something else happened the same night
	The records point the other way: it showed up in the good stretch too, and she still slept fine

4. Then add clues the records show that she didn't list
	Examples: a new medication (check the journals for a doctor visit), something weighing on her (freewriting), chatting with the AI right before bed (journals, message times), phone in the bedroom, skipping the bedtime routine

5. End with one suggestion only: which variables she could test tonight
	Change just one or two at a time, so the first line of tomorrow morning's freewriting tells her whether it worked
	For anything health-related (medication, feeling unwell), only suggest asking a doctor or pharmacist. Never tell her to stop a medication

▋ What the report has to spell out

⇨ The start and end dates of the good stretch and of the bad stretch
⇨ Which nights have no record
⇨ Which file and which day each clue comes from (`[[2027-03-08 Schedule]]`, `[[2027-03-08 Food Log]]`)
⇨ Don't write "so the cause is ..."; write "here's how these records line up side by side"

▋ Where to write it

⇨ Add a summary line to "📝 Today's log" in today's journal: the time, what she asked, how the assistant sorted the clues (supported, not enough, points the other way), the extra clues, and what to test tonight
⇨ Whatever she decides to test goes in the "Next experiment" box in [[How to Sleep Well]] (or the matching life note), date first

▋ Example: on 3/9 Hannah asks "Why have I been sleeping so badly lately?"

⇨ Good stretch: the ten nights covered by freewriting from 2/15–2/24 (the nights of 2/14–2/23). Nine were good. The night of 2/20 (a movie until 12:30 AM) was so-so. No freewriting 2/25–2/28
⇨ Bad stretch: freewriting from 3/1–3/9 (the nights of 2/28–3/8). Worst was the night of 3/8, watch recovery 22
⇨ The five she listed herself
	Climbing too late: supported. In February she always started climbing at 7 PM and slept well every time. She climbed until 9 PM on 3/2 and until 10:30 PM on 3/8, and slept badly both nights. On 3/4 she climbed at 7 PM as usual and slept really well
	Boba and sugary drinks: supported, but other things happened those nights too. She had one after 3 PM on 3/1, 3/2, 3/5, and 3/8, and three of those four nights were bad (3/1 was so-so). On 2/19 she had one at 2 PM and still slept well
	Cold medicine: not enough evidence. It only shows up the night of 3/8, when four other things happened too. The label says it can cause sleeplessness and a racing heart. Suggest calling the doctor's office or asking a pharmacist whether the evening dose should change
	Chatting with the assistant until 12:10 AM: not enough evidence, only the night of 3/8. But on 3/1, 3/3, and 3/5 the daily reflection ran right up to bedtime, and those nights were so-so, so-so, and bad
	Work stress: 3/4 doesn't fit. Launch season was just as busy, but she left work on time, climbed at 7 PM, and slept really well
⇨ What she didn't list: her last bite. In February it was always before 9 PM. On 3/2, 3/5, and 3/8 it was after 9:30 PM, and all three nights were bad. On 3/4 she finished at 8:45 PM and slept really well. Also, on 3/8 her phone came into the bedroom and she skipped the bedtime routine. In those ten days in February, the phone always stayed in the living room
⇨ Suggested test for tonight: phone stays in the living room + last bite by 9 PM (the two February habits that kept slipping this week). Take the cold medicine as the doctor said, and call the doctor's office or a pharmacist about the evening dose first

## Notes

⇨ The daily reflection only looks back at the day. Anything longer-term goes in the Sunday review (weekly-review)

⇨ Freewriting and the idea inbox are thinking on paper. It's normal for her to contradict herself. Write it down, don't challenge it

> General rules (read before editing / punctuation / tone / list files after writing): see [[Skill Rules]] (`000 SYSTEM/Skill Rules.md`).
