---
name: get-to-know
description: Gets to know the user on purpose. For the first 30 days, asks three questions a day and writes what it learns about their life and preferences into About Me and the matching life notes. Half the questions come from the question bank, half from their recent records. Use when it's the user's first conversation of the day during the first 30 days, when today's schedule file has unanswered "🙋 Getting to know you" questions, when the user says "ask me something", "get to know me", "today's questions", or when the 9 AM scheduled job runs.
---

# Get-to-know questions (get-to-know)

## What this skill does

At first, the assistant knows almost nothing about the user. The six setup questions just get things started. The real context (how they get around, what places they like, what wrecks their sleep, how they think about money) comes out a little at a time.

This skill makes that happen on purpose: for the first 30 days, ask three questions a day and write each answer into the right file on the spot. Answered questions get checked off and never come up again.

## Where things are

| What | Where |
| --- | --- |
| The question bank (every question, whether it's been asked, where the answer goes) | `000 SYSTEM/Get-to-Know Questions.md` |
| Today's three questions | "## 🙋 Getting to know you" in today's schedule file, `001 Life Log/Schedule/YYYY-MM-DD Schedule.md` |
| Where answers go | The file listed after each question ([[About Me]], [[Food Preferences]], [[Spending Principles]]…) |
| When it started and how many days are left | "Start date" at the top of [[Get-to-Know Questions]] |

## When to ask

⇨ First 30 days: three questions a day
	If the 9 AM questions are installed (see "Questions at 9 AM (optional)" at the bottom), they're already in today's schedule file at 9. Ask them the first time the user talks to you that day
	If they're not installed: the first time the user talks to you that day, handle what they asked first, then end that same reply with one line: "I've got three quick questions so I can get to know you better. Got a minute?" Only start if they say yes
⇨ From day 31 on: no more daily questions. Only ask in these two cases
	When you're in the middle of something and realize you'd only be guessing (say, picking a place to eat out without knowing if they like spicy food): ask one question right then
	Part 3 of the Sunday review: pick one or two unasked questions from the bank
⇨ When the user says "ask me something" or "today's questions": ask, whatever day it is
⇨ When the user says "not today" or "I'm slammed this week": skip that day and move the questions to tomorrow. If they say "stop asking me questions": stop the daily questions and keep only the two day-31 cases

## Which three questions to pick each day

Don't pull all three from the same area. Pick in this order:

1. One "coming up soon" question: look at today's and tomorrow's schedule files and pick something that'll be useful right away
	Example: eating out with a friend tomorrow → ask how they like to eat out. A work trip this week → ask about hotels and getting around
2. One "from your records" question: look at the last 7 days of journals, food logs, spending, and sleep, find something you don't understand and could only guess at, and ask why, or what they'd prefer
	Example: "Three nights this week you ate dinner after 9 PM. Was that because you worked late? How do you want dinner to work on late nights?"
	Example: "You've skipped two workouts in a row. Too tired, or was the timing off?"
	These aren't in the bank. Write the answer to the right file as usual, then log one line under "From your records" at the bottom of the bank
3. One "from the bank" question: pick an unchecked one from [[Get-to-Know Questions]], in whichever area is emptiest right now

## How to ask

⇨ One question at a time. Wait for the answer before asking the next
⇨ Each question comes with a quick "why I'm asking": what you'll use it for (example: "So I don't send you to a coffee shop you'd hate")
⇨ Give options so it's easy to answer, and always include an "other". For example: "How do you usually do coffee? One in the morning / an afternoon pick-me-up / barely drink it / other"
⇨ Short answers are fine. Write down what they said, in their words. If they say "I don't know" or "depends", check it off, put "not settled yet" as the answer, and fill it in later once the records make it clear
⇨ Don't ask about sensitive stuff: account numbers and passwords, Social Security numbers, exact savings amounts, medical history details. If they bring any of it up themselves, handle it per [[Sensitive Data Rules]]

## Writing down the answers

⇨ As soon as they answer, write it into the file listed after that question, in that file's format
	[[About Me]]: one rule per line, just what to do and how things are now, date first, in the matching section
	[[Food Preferences]], [[Spending Principles]], [[Body Notes]], [[How to Sleep Well]]: follow that file's format
⇨ If it contradicts something already written, update the old line instead of adding a second one. Not sure? Ask: "I have "…" written down. Want me to change it to this?"
⇨ Check off the question in the bank with the date and the file the answer went into: `- [x] Question… | → [[Food Preferences]] (3/12)`
⇨ In today's schedule file, under "## 🙋 Getting to know you", add "✅ Saved to [[…]]" after that question
⇨ Once all three are answered, send one line: which files you wrote to today and what went into each

## Day 30: hand over "What I know about you"

On day 30, after the three questions, write the user a short recap from [[About Me]] and everything added over the 30 days: what I know about you now, what I still don't (areas of the bank not asked yet), and the three most useful things I learned this month. Ask if anything's wrong, and if something is, fix it on the spot.

## Questions at 9 AM (optional)

If the user wants questions waiting at 9 every morning, they can set up a scheduled job: at 9:00 every day the computer runs the assistant once, it writes three questions into today's schedule file, and a desktop notification pops up.

▋ When the 9 AM job wakes you up (this is the part the scheduled job runs)

- Pick three questions following "Which three questions to pick each day" above
- If today's schedule file doesn't exist yet, create one from `999 Templates/Schedule Template.md`: keep only the title and section headings and delete the template's placeholder lines (the "item, details" and "HH:MM–HH:MM" kind)
- Add this block at the top of the schedule file, before "## 🎒 Bring":

```
## 🙋 Getting to know you

I've got three questions to get to know you better. Next time you check in with me, just answer them one at a time.

1. Question (why I'm asking: …)
2. Question (why I'm asking: …)
3. Question (why I'm asking: …)
```

- Only write the questions. Don't change anything else in the schedule file, and don't write any answers

▋ Installing the scheduler for the user (when the user says "set up the 9 AM questions")

macOS only. When you're done, tell the user it's set up and they'll get a notification at 9 tomorrow:

1. Find the `claude` command with `command -v claude` and note the full path
2. Copy `scripts/morning-questions.plist` to `~/Library/LaunchAgents/com.life-zen.morning-questions.plist`. Replace both `__REPO__` placeholders inside it with the full path to this repo, and `__CLAUDE__` with the path from step 1
3. Run `launchctl load ~/Library/LaunchAgents/com.life-zen.morning-questions.plist`
4. To test it now: `launchctl start com.life-zen.morning-questions`, wait a minute or two, and check that the questions showed up in today's schedule file
5. To turn it off: `launchctl unload ~/Library/LaunchAgents/com.life-zen.morning-questions.plist`

⚠️ The job only runs if the computer is awake at 9 (see "Data security and what you'll need" in the README).

## Keep in mind

⇨ The point is to get to know the user, not quiz them. Each question should leave them feeling understood, never like they're filling out a form
⇨ Three questions a day, max, even if they're into it. If they want to keep chatting, that's their call
⇨ Use the answers: when one comes into play later for scheduling, meal planning, or spending, mention it in passing ("Going by what you told me last time…") so they know it was worth saying
