---
name: get-to-know
description: The assistant actively gets to know the user. For the first 30 days, it asks three questions a day and writes what it learns about the user's life and preferences into About Me and the matching life notes. Half the questions come from the question bank, half come from the user's recent records. Use when it is the user's first conversation of the day during the first 30 days, when today's schedule file has unanswered "🙋 Getting to know you" questions, when the user says "ask me something", "get to know me", "today's questions", or when the 9 AM scheduled job runs.
---

# Get-to-know questions (get-to-know)

## What this skill does

At first, the assistant knows almost nothing about the user. The six setup questions are only enough to get started. The real context (how they get around, what kind of places they like, what wrecks their sleep, how they feel about money) has to come out a little at a time.

This skill has the assistant do that on purpose: for the first 30 days, ask three questions a day and write each answer into the right file on the spot. Answered questions get checked off and never asked twice.

## Where things are

| What | Where |
| --- | --- |
| The question bank (every question, whether it's been asked, where the answer goes) | `000 SYSTEM/Get-to-Know Questions.md` |
| Today's three questions | "## 🙋 Getting to know you" in today's schedule file, `001 Life Log/Schedule/YYYY-MM-DD Schedule.md` |
| Where answers go | The file listed after each question ([[About Me]], [[Food Preferences]], [[Spending Principles]]…) |
| When it started and how many days are left | "Start date" at the top of [[Get-to-Know Questions]] |

## When to ask

⇨ First 30 days: three questions a day
	If the 9 AM questions are installed (see "Questions at 9 AM (optional)" at the bottom): the questions are already in today's schedule file at 9. Ask them the first time the user talks to the assistant that day
	If they're not installed: the first time the user talks to the assistant that day, finish what they asked for and reply first, then add one line at the end of that same reply: "I've got three quick questions to get to know you better. Is now a good time?" Only start if they say yes
⇨ Day 31 on: stop asking every day. Only ask at these two times
	When the assistant is doing something and realizes it doesn't know and can only guess (say, picking a place to eat out without knowing if they like spicy food): ask one question right then
	Part 3 of the Sunday review: pick one or two questions from the bank that haven't been asked yet
⇨ When the user says "ask me something" or "today's questions": ask any time, no matter what day it is
⇨ When the user says "not today" or "I'm slammed this week": skip that day and carry the questions over to tomorrow. If they say "stop asking me questions": stop the daily questions and keep only the two day-31 cases

## Which three questions to pick each day

Don't take all three from the same area. Pick in this order:

1. One "coming up soon" question: look at today's and tomorrow's schedule files and pick something that'll be useful right away
	Example: eating out with a friend tomorrow → ask about eating-out preferences; a work trip this week → ask about hotel and getting-around habits
2. One "from your records" question: look at the last 7 days of journals, food logs, spending, and sleep, find a spot the assistant doesn't understand and can only guess at, and ask why or what they prefer
	Example: "You had dinner after 9 PM three nights this week. Was that working late? On late nights, how do you want dinner planned?"
	Example: "You skipped two workouts in a row. Were you too tired, or was the time slot wrong?"
	These questions aren't in the bank. After asking, write the answer to the right file as usual, and log one line under "From your records" at the bottom of the bank
3. One "from the bank" question: pick an unchecked question from [[Get-to-Know Questions]], from whichever area is emptiest right now

## How to ask

⇨ One question at a time. Ask the next one only after they answer
⇨ Each question comes with a quick "why I'm asking": what you'll use it for (example: "Asking so I don't steer you to a coffee shop you'd hate")
⇨ Give options so it's easy to answer, but always leave an "other": for example, "Your coffee is mostly: one in the morning / an afternoon pick-me-up / I barely drink it / other"
⇨ Short answers are fine. Write down what they said in their own words. If they say "I don't know" or "depends", check it off, write "not settled yet" as the answer, and fill it in later once the records make it clear
⇨ Don't bring up sensitive things: account numbers and passwords, Social Security numbers, exact savings amounts, details of medical history. If they share any of it themselves, handle it per [[Sensitive Data Rules]]

## Writing down the answers

⇨ As soon as they answer a question, write it into the file listed after that question, following that file's own format
	[[About Me]]: one rule per line, only what to do and how things are right now, date in front, in the matching section
	[[Food Preferences]], [[Spending Principles]], [[Body Notes]], [[How to Sleep Well]]: follow that file's format
⇨ If it conflicts with something already written: change the old line instead of stacking two. If you're not sure, ask: "I've got "…" written down. Want me to change it to this?"
⇨ Check off the question in the bank, and add the date and the file the answer went into: `- [x] Question… | → [[Food Preferences]] (3/12)`
⇨ In today's schedule file, under "## 🙋 Getting to know you", add "✅ Saved to [[…]]" after that question
⇨ Once all three are answered, reply with one line: which files you wrote to today and what you added to each

## Day 30: hand over "What I know about you"

On day 30, after the three questions, write the user a short piece based on [[About Me]] and everything added over these 30 days: what I know about you now, what I still don't (the areas in the bank that haven't been asked yet), and the three most useful things I learned this month. Ask if anything's wrong, and fix it on the spot if so.

## Questions at 9 AM (optional)

If the user wants questions waiting for them at 9 every morning, they can install a scheduled job: at 9:00 every day the computer runs the assistant once, it writes three questions into today's schedule file, and a desktop notification pops up.

▋ When the 9 AM job wakes you up (this is the part the scheduled job runs)

- Pick three questions following "Which three questions to pick each day" above
- If today's schedule file doesn't exist yet, create one from `999 Templates/Schedule Template.md`: keep only the title and the section headings, and remove all the placeholder lines from the template (the "item, details" and "HH:MM–HH:MM" kind)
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

This only works on macOS. After these steps, tell the user it's set up and they'll get a notification at 9 tomorrow:

1. Make sure the `claude` command can be found: `command -v claude`, and note the full path
2. Copy `scripts/morning-questions.plist` to `~/Library/LaunchAgents/com.life-zen.morning-questions.plist`. Replace both `__REPO__` placeholders inside it with the full path to this repo, and `__CLAUDE__` with the path from step 1
3. Run `launchctl load ~/Library/LaunchAgents/com.life-zen.morning-questions.plist`
4. To try it right away: `launchctl start com.life-zen.morning-questions`, then wait a minute or two and check whether the questions showed up in today's schedule file
5. To turn it off: `launchctl unload ~/Library/LaunchAgents/com.life-zen.morning-questions.plist`

⚠️ The job only runs if the computer is awake at 9 (see "Data safety and tech requirements" in the README).

## Keep in mind

⇨ This skill is about getting to know the user, not quizzing them. The questions should make them feel understood, not like they're filling out a form
⇨ Three questions a day, max, even if they're really into it. If they want to keep chatting, that's up to them
⇨ Put the answers to use: later, when an answer comes into play for scheduling, meal planning, or spending, mention it in passing ("going with what you told me last time…") so they know it was worth saying
