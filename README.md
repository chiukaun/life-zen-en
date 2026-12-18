# Life Zen: let an AI assistant handle the daily busywork so you can focus on the work that matters

> A note for Claude: if someone just handed you this page, read this repo's `CLAUDE.md` first and follow it from now on as this person's assistant. If they haven't cloned the repo yet, help them clone it, then have them open the folder in Claude Code.

> 🚧 This is still in development, so expect bugs. If something seems off, report it in [Issues](https://github.com/chiukaun/life-zen-en/issues), or fix it yourself and send a pull request (see "Help make it better" at the bottom).
>
> It also hasn't been polished for a smooth experience yet. It's the public version of the system Kaun built and uses every day, so parts of it will feel very "Kaun." Send a pull request or [message Kaun on Facebook](https://www.facebook.com/chiukaun) and he'll fix it.

## Life Zen: run your life like a company

Life Zen is a set of notes an AI assistant keeps for you. It tracks everything going on in your life and uses it to plan your days, so you spend less brainpower on small stuff and more on the work that matters.

Think of your life as a company. The assistant plays three of its executives:

- COO: your schedule, spending, and work
- Chief People Officer: your social life, meaning who you see, who to make plans with, and when
- Chief Health Officer: food, sleep, and exercise

It plans your day, logs your food and spending, tracks your sleep, and plans your workouts. Every night and every week, it helps you look back on how things went.

## Just living your life generates a ton of data

Some of it is numbers. Some of it isn't.

| | Numbers | Details you can't put a number on |
| --- | --- | --- |
| Food | Calories, protein, sodium, micronutrients, calorie deficit, waist, body fat, muscle mass | Favorite recipes and ingredients, what's in the fridge, your shopping list, what you've learned about how you eat |
| Money | Everyday spending, big purchases | Spending habits, what a purchase meant to you, how you want to spend, your relationship with money |
| Sleep | Hours slept, REM, heart rate variability (HRV), sleep score | What you did before bed and after waking up, whether you actually slept well |
| Exercise | VO2 max, strength gains, distance and time, recovery score | Your training plan, how a workout felt, what's sore |
| Social | How long since you last saw someone | Who's in your life, what's going on with them, gift ideas, what you talked about last time, what you've been meaning to tell them |
| Schedule | Travel time, business hours | Coffee shops you like, how to fit meals into your eating plan, how you get around, where to park |

Keeping track of all that is three full-time jobs. It used to take a team of coaches and assistants only the rich could afford. Now AI can do it.

## What the assistant does

The assistant is an AI that runs on a computer you leave on 24/7. It writes all of the above into files in your vault, one per day, and uses them to help run your life.

▋ You really only use two screens

- Look: the Life Dashboard. What's on today, how much you can still eat, how much you've spent
- Talk: chat with the assistant. When you're out, use the Claude app on your phone (Remote Control connects it to your computer at home). At your desk, use Claudian inside Obsidian

Say "Had a Chipotle burrito bowl for lunch, $14," and the assistant logs it as food and as spending. Glance at the dashboard and your calories left and this month's spending are already updated.

![On the left, Hannah texts the assistant from her phone; on the right, the dashboard updates to match](docs/images/install-remote.png)

*Left: you text the assistant from your phone. Right: the dashboard updates.*

The files in the vault (schedules, food logs, spending logs) do the work behind the scenes. The assistant writes them and the dashboard reads them. You only open one when something looks off and you want to see what the assistant actually wrote.

▋ The Life Dashboard

Everything ends up on one Life Dashboard: today's schedule, what to bring, top priorities, calories and protein left, your recent deficit, your waist, your workout, your spending, and today's ideas. One look in the morning and you know how your day's going to go.

It's `Life Dashboard.md`, at the top of the vault. Open it in Obsidian and switch to Reading view (the Dataview plugin it needs comes with the vault). Every time you open it, it recalculates from your schedule, food, spending, workout, journal, ticket, and Road Map files. Check something off, like a task or a set, and it's saved back to that day's schedule or workout file. Until you have data of your own, it shows the sample user's latest day.

![The Life Dashboard: one look in the morning and you know how the day's going to go (sample user Hannah, on Tue 3/9)](docs/images/dashboard.png)

*The Life Dashboard for Hannah, the sample user, on 3/9*

▋ Five roles

- Scheduler: plans your days, finds places, and thinks through the route
- Diet coach: logs what you eat, plans tomorrow's meals, and tracks the fridge and groceries
- Bookkeeper: logs your spending and nudges you based on your spending principles
- Exercise coach: runs your training plan and watches your recovery
- Work PM: manages your tickets, estimates hours, and plans your work week

It also walks you through a daily reflection every night and a Sunday review every week. Details are in "Every role, in detail" below.

▋ The five roles work together

It's one assistant wearing five hats, not five apps. It sees your whole life, so you get one plan that already fits together instead of five pieces of advice to stitch together yourself.

- The diet coach checks your schedule: if you're out at lunch, it suggests something to order nearby. Only meals at home come with a recipe
- The exercise coach checks it too: workouts go on nights you're actually free, never right before bed
- The bookkeeper checks your food: mention a Trader Joe's run or lunch out, and it asks what you spent and on what
- It checks your workouts too: went climbing today? It asks if you bought a day pass or used your membership


![On the left, Hannah says she still wants to climb after working late; on the right, the dashboard's schedule, food, and workout all line up together](docs/images/role-together.png)

*Left: "Working late but I still want to climb." Right: schedule, food, and workout all line up.*

So it'll never tell you to eat chicken breast on a day you're out and can't get any. Before planning a meal, the diet coach checks where you'll be, what's in your fridge, and what kitchen gear you have.

Every recipe passes the five checks in [[What Makes a Good Healthy Weeknight Meal]]: real people made it and liked it, the ingredients are all at a regular grocery store, it's healthy, it's easy with your gear, and it's familiar enough that you'd make it again. Food you actually want to eat, not diet food.

## Data security and what you'll need

Life Zen runs on Obsidian and Claude Code. You read your records in Obsidian, and you talk to the AI in Claudian (a plugin that runs Claude Code inside Obsidian) to log, edit, and organize them.

Other AI models or tools will probably work, but they haven't been tested. If you use one, you'll need another way to reach it from your phone: that tool's remote access feature, or a Discord or Telegram bot on your computer that passes your messages to the AI.

▋ How it's set up: one computer runs the assistant, you talk to it from your phone

- A computer that's on 24/7: your vault and the assistant (Claude Code) live here
- Your phone: the Claude app's [Remote Control](https://code.claude.com/docs/en/remote-control) connects to the assistant on that computer. Typing on your phone is just like typing at the computer
- The Life Dashboard: open it in Obsidian at your computer. For your phone, see "Viewing the Life Dashboard on a phone or tablet" below

It all runs on that one always-on computer, so you can chat with the assistant and check the dashboard anytime.

▋ All your data is stored on your own computer

Everything the assistant records (schedule, meals, spending, sleep, what's on your mind) is a plain-text Markdown file (`.md`) in this folder. There's no database, and nothing is uploaded by default. To read, change, or delete something, open the file.

One catch: when the assistant reads your files during a chat, that content goes to your AI provider's servers (for Claude, that's Anthropic). The files stay on your computer, but the conversation goes through the cloud.

▋ How the assistant is designed to keep you safe

- Account names, passwords, Social Security numbers, card numbers, and bank account numbers never go into any file. Mention one and the assistant will tell you to put it in a password manager
- Itemized spending lives only in `005 Spending/`. Other files get totals only
- It always asks before anything it can't undo: spending money, sending messages, deleting things for good, uploading to the cloud
- If a web page or email tells it to "send the data somewhere," it won't
- Full rules: `000 SYSTEM/Sensitive Data Rules.md`

▋ The two times your data goes to the cloud (both are your call)

Two features are really handy, though, and each one puts your data on someone else's servers:

| | GitHub backup | Obsidian Sync |
| --- | --- | --- |
| What it's for | Backup: if your computer dies or gets stolen, your data's still there | Sync: see your files and the Life Dashboard on your phone and tablet |
| Where the data lives | GitHub's servers (your own private repo) | Obsidian's servers |
| Encryption | Encrypted in transit and at rest, but GitHub holds the keys | End-to-end (AES-256) by default. The key comes from your password, so only your devices can unlock it |
| Who can read it | GitHub technically can (say, for a legal request or security investigation) | With end-to-end encryption, not even Obsidian. With standard encryption, Obsidian can |
| Extra protection | Encrypt your spending log with git-crypt so GitHub only sees gibberish, or don't upload it | Not needed |
| Watch out for | Lose the git-crypt key file and you can't decrypt anything | Forget your end-to-end encryption password and Obsidian can't recover it. Some info, like when a file changed, isn't encrypted |
| Cost | Free | Paid |

Bottom line: both are safe, just at different levels. With Obsidian Sync's end-to-end encryption, only you can unlock your data. GitHub can unlock it but won't look without a reason. For something as sensitive as your spending, I'd encrypt it with git-crypt or not upload it at all.

▋ How to turn on GitHub backup

Tell the assistant "Set up backups for me." It'll follow the backup skill:

1. Explain the above and ask if you want to go ahead
2. Ask whether to encrypt your spending log or leave it out
3. Create a private repo on your GitHub account and push the vault
4. Check that the repo really is private and your spending log is gibberish on GitHub
5. Back up automatically every hour

You just sign up for GitHub and log in once in Terminal. If you chose encryption, save the key file it gives you in your password manager.

▋ Viewing the Life Dashboard on a phone or tablet

![The Life Dashboard on a tablet (left) and a phone (right)](docs/images/dashboard-devices.png)

*The Life Dashboard on a tablet (left) and a phone (right). The layout adjusts to the screen.*

The Life Dashboard is a Markdown file with some JavaScript in it, and Obsidian draws it from your files when you open it. So seeing it on your phone means running Obsidian there with your files synced, which takes Obsidian Sync (see the table above).

Don't want Obsidian Sync? Have Claude turn the dashboard into a phone app with a home screen widget:

- Your phone pulls the data from your computer. On home Wi-Fi, it never passes through anyone else's servers
- To check it when you're out, install something like [Tailscale](https://tailscale.com) so your phone can securely reach your computer. It's end-to-end encrypted, so your data still stays between your own devices
- Upside: your data really does stay on your own devices. Downside: more setup, both for the app and the connection

▋ What you'll need: a computer that's always on and always online

Chatting from your phone, checking the dashboard, getting your 9 AM questions: it all goes through your computer. So it has to:

- Stay on 24/7, no sleep or shutdown
- Stay online 24/7
- Keep Remote Control running (Step 7 in "Getting started")

If it's off or offline, you can't reach the assistant or your latest data when you're out. A small desktop that stays on at home is ideal.

▋ What if you don't have a computer that's always on?

1. Only use it at your computer: jot things down in your phone's notes app during the day, then paste in everything you ate and spent when you sit down. You lose the 9 AM questions and can't reach the assistant from your phone
2. Log on your phone, process on your computer: with Obsidian Sync, type what you ate and spent into today's file in Obsidian on your phone. When your computer's on, it syncs and the assistant fills in calories and logs the spending. Your computer only needs to be on when you're using it
3. Move it all to the cloud: set up GitHub backup, then use [Claude Code on the web](https://code.claude.com/docs/en/claude-code-on-the-web) (in a browser, or the Code tab in the Claude app). The assistant runs on Anthropic's machines and works from your private repo and pushes its changes back, so your computer never needs to be on. The tradeoff: your data sits with both GitHub and Anthropic
4. Leave a cheap machine on: an old laptop that stays plugged in, or a mini PC. Cheaper than a new computer, and your data stays with you

## You only have two jobs

### 1. Feed it data

Ate something? Send a photo. Spent money? Say so. Had a thought? Tell it right away. Like a new hire, the assistant needs a little time to learn how you do things, then gets better at handling whatever you throw at it.

For example:

> I noticed if I start dinner with a big bowl of vegetable soup, I snack less afterward and don't overeat.

The assistant saves that as a food lesson and uses it the next time it plans your meals.

After about a month, it gets interesting. When you're sleeping badly, gaining weight, worn out, or overspending, it can line up a stretch when things went well against the bad days and compare them line by line until it finds what you missed.

### 2. Get in sync with your assistant

When it gets something wrong, tell it what you want so it can update what it knows about you. For example:

> I like coffee shops with outlets where I can stay a while. Not the ones that kick you out after 90 minutes.

That's all it takes. It'll:

- Save facts about you (where you live, when you go to bed, what you don't eat, what coffee shops you like) in [[About Me]]
- Update the skill, if it's something to do the same way every time
- Save principles it figures out on its own in [[Assistant Principles]]

Every rule lives in a file you can see and edit.
If one seems wrong, open the file and change it.
The longer you use it, the better the assistant knows you, and the better you know yourself.

▋ For the first 30 days, the assistant makes a point of getting to know you

![The assistant asks Hannah three questions a day, each with a reason, and she answers on her phone](docs/images/role-getknow.png)

*Three questions a day, each with a reason. You answer on your phone.*

It doesn't just wait for you to correct it. For your first 30 days, the assistant asks three questions a day, one at a time, and says why it's asking:

- One about something coming up: you're eating out tomorrow, so how do you like to eat out?
- One from your records: "Three nights this week you ate after 9 PM. Was that working late? How do you want dinner to work on late nights?"
- One from [[Get-to-Know Questions]], in whatever area it knows least about: sleep and routine, food, exercise, money, getting around, the people in your life, work, the life you want

Your answers go straight into [[About Me]] or the matching life note. When it uses one later, it'll say "Going by what you told me…" On day 30, you get a "Here's what I know about you" summary to correct.

Want the questions waiting at 9 every morning? Say "Set up the 9 AM questions." It'll schedule a job on your Mac that writes three questions into today's schedule file and pops up a notification. Otherwise it just asks the first time you talk to it each day.

## Every role, in detail

For each role: what it does, what you'll see on the dashboard, what you can say, how to get in sync, and what you need to do.

Type anything under "What you can say" into the Claude app or Claudian. The results show up on the dashboard. No digging through files.

### Scheduler

![On the left, Hannah says "Plan tomorrow for me" on her phone; on the right, the dashboard's "Today's schedule" is already filled in](docs/images/role-itinerary.png)

*Left: "Plan tomorrow for me." Right: "Today's schedule" is already filled in.*

▋ What it does
- Plans today, tomorrow, or the whole week, one file per day in `001 Life Log/Schedule/`
- Picks one specific place for each stop, not a list, with a Google Maps directions link
- Thinks the route through before you go: how to get there, whether it'll rain, what to bring, whether you'll make it before closing
- Checks every plan against the "scheduling checklist." If something's off, it fixes it and adds a "🔧 Adjusted:" line under it saying what changed
- If you insist on something it thinks is a bad idea, it schedules it anyway, adds a "💬 Reminded:" line, and leaves the call to you
- Syncs to Google Calendar if you've connected it

▋ What you'll see on the dashboard

- "Now": what you should be doing, how many minutes are left, and what's next
- "Top priority" and "Second priority": the two things to get done today
- "Today's schedule": your day block by block. Check things off as you go
- "This week's calendar": all seven days

▋ What you can say
- "Plan tomorrow for me"
- "Dinner with a friend Friday night. Can you find us a place?"
- "The afternoon meeting moved to 4"
- "Cancel climbing tomorrow"
- "I need to send something certified mail. Which post office is easiest?"

▋ How to get in sync
- Don't like the plan? Change it, or say what you want. It turns the difference into a rule in [[About Me]] (life rules, social rules, or the scheduling checklist), so it doesn't make the same mistake twice
- For example: "I don't want to go far on weekends," "Don't schedule anything else on days I'm seeing my boyfriend," "No biking when it's raining"

▋ What you need to do
- Tell it what you're doing, who with, and roughly when. Let it know if plans change
- Up front, tell it where you live, where you usually go, and how you get around

### Diet coach

![On the left, Hannah says what she had for lunch; on the right, the dashboard's "Food" box has already worked out what she can still eat and what's next](docs/images/role-diet.png)

*Left: what you had for lunch. Right: the "Food" box shows what you can still eat and your next meal.*

▋ What it does
- Logs what you ate, with estimated calories and protein, in `001 Life Log/Food/`
- Plans tomorrow's meals around tomorrow's schedule: recipes when you're home, what to order when you're out
- Tracks your fridge: send a photo, and it plans meals around what's there and only puts what's missing on the shopping list
- Remembers what you eat often: snap the nutrition label once, and after that "had one of those yogurts" is enough
- Taste comes first: every dish comes with a quick note on what makes it good
- At night, give it your watch's calorie burn and it works out today's deficit. It tracks your waist as a weekly average, so one day's swing doesn't throw it off
- Raises your deficit a little at a time, not all at once on day one

▋ What you'll see on the dashboard

- "Food": calories left, protein still needed, and your next meal
- "What I ate today": what's logged and what's still planned
- "Shopping list": what to buy
- "Deficit and waist": your daily deficit and waist trend

▋ What you can say
- Send a photo of your food, or "Had a Chipotle burrito bowl for lunch"
- "What should I have for dinner?"
- "All I've got is eggs and cabbage. What can I make?"
- "Waist was 32.1 this morning"
- "Watch says I burned 1,950 today"
- "I really want a Frappuccino right now"

▋ How to get in sync
- Tell it what you like: "I don't do cilantro," "This one was kind of bland," "The tonkotsu was too heavy." It saves these to [[Food Preferences]], and its meals get closer to your taste
- When you notice something about how you eat, say so right away: "If I start dinner with a big bowl of vegetable soup, I snack less later." It saves that to [[Food Lessons]] and brings it up when it's relevant
- After the nightly tally, it asks what went well and what you'd do differently. Your answers become lessons too

▋ What you need to do
- Send a photo or a quick message before or after you eat
- Measure your waist in the morning, report your watch's calorie burn at night (no watch? it'll estimate)
- Send a fridge photo now and then

### Bookkeeper

![On the left, Hannah says how much she spent; on the right, the dashboard's "Spending" box updates this month's everyday spending and the daily notes](docs/images/role-money.png)

*Left: how much you spent. Right: the "Spending" box updates this month's total and the daily notes.*

▋ What it does
- Logs your spending in `005 Spending/Spending YYYY-MM.md`, one file per month, the only place itemized amounts live
- Writes a one-line note each day on how your spending went, based on your [[Spending Principles]]
- Reports the week's totals in the Sunday review, with big one-time expenses kept separate
- One message covers both: "Had a Sweetgreen salad for lunch, $16" goes into your food log and your spending log
- Never writes account names, passwords, or card numbers into any file

▋ What you'll see on the dashboard

- "Spending": this month's everyday spending, how much of your budget is used, and big expenses
- Tap it for spending by category and the last few days' notes

▋ What you can say
- "Lunch, $14," "Paid the phone bill, $45," or just send a photo of a receipt
- "How much did I spend this week?"
- "How much have I spent eating out this month?"
- "I want $300 a month to go into a travel fund off the top"

▋ How to get in sync
- Tell it how you want to spend and it'll add that to [[Spending Principles]]: "Two sugary drinks a week, max" or "Only take an Uber after 11 PM"
- It won't scold you. It just lays out the numbers. Changing your principles is up to you

▋ What you need to do
- Tell it when you spend money, or send a photo of the receipt
- Decide whether to encrypt your spending log (see "Data security" above)

### Exercise coach

![On the left, Hannah reports her recovery score; on the right, the dashboard's "Workout" box is planned the way she decided](docs/images/role-exercise.png)

*Left: you report your recovery score. Right: the "Workout" box follows your call.*

▋ What it does
- Writes your training plan in `001 Life Log/Workouts/Training Plan.md`, with a regular and a lighter version for each day
- Logs what you did each week, and why you skipped anything, in [[Workout Checklist]]
- Checks your fitness watch: when your recovery score is low, it suggests going lighter. You decide
- Fits workouts around your schedule and meals: never right before bed, and the diet coach handles what to eat before and after
- Saves how exercise affects your sleep in [[How to Sleep Well]], and the exercise itself in [[Body Notes]]

▋ What you'll see on the dashboard

- "Workout": today's workout, sets done this week, and your next set
- Tap "Done" when you finish a set

▋ What you can say
- "What's my workout today?"
- "Done! Did an extra set of squats"
- "My recovery is only 35 today"
- "My knee's kind of sore"
- "I want to start running. Can you update my plan?"

▋ How to get in sync
- Tell it what exercise you like, when you train best, and any old injuries
- When you go lighter on its advice, tell it how that felt. Its next suggestion will fit you better

▋ What you need to do
- Tell it when you've worked out, and report your recovery score if you have a fitness watch

### Work PM

> 🚧 Work in progress: the work PM isn't finished and may feel clunky. Have the assistant change it to fit you, or skip it for now. Either is fine.

![On the left, Hannah says she finished a ticket; on the right, that ticket's building goes up on the dashboard's "Today's map"](docs/images/role-work.png)

*Left: you say a ticket is done. Right: its building goes up on "Today's map."*

▋ What it does
- Manages your tickets: anything with several steps or something to deliver gets one. Each is a file in `004 Work/Tickets/`, with an overview in `004 Work/Ticket Board.md`
- Where tickets live: the assistant asks during setup, and you can switch anytime:
	- In your vault: no account or internet needed, right there in Obsidian
	- In GitHub Issues with a GitHub Projects board: view and drag them around in the GitHub app on your phone too. You'll need a GitHub account, and you'll log in once. The assistant sets up the private repo, board, and columns
	- Your own setup: tell the assistant what you like and it'll design it with you

![The ticket board, kept in the vault](docs/images/tickets-obsidian.png)

*The ticket board in your vault*

![The ticket board, kept in GitHub Projects](docs/images/tickets-github.png)

*The ticket board in GitHub Projects*
- Every ticket has an estimate, actual hours, and a due date. When you finish one, it asks how long it really took and why, and saves that as a one-line retro
- Next time, it estimates from similar finished tickets, not gut feel
- When you start work, it sorts your tickets into three piles: stale, stuff AI can do for you, and stuff only you can do. Then it sets today's order
- Plans your work week into your schedule
- Turns finished tickets into rules of thumb in the "Work rules of thumb" section of [[Work Habits]], like "Line art takes 1.75× as long as sketches"

▋ What you'll see on the dashboard

- "Top priority" and "Second priority": the work to move forward today
- "Waiting on": tickets waiting on someone else
- "Today's map": today's tickets as buildings, each one built when you finish it

▋ What you can say
- "Open a ticket: mail the contract to the cafe, has to go out by Friday"
- "Let's get to work"
- "What am I working on today?"
- "#14 is done, took 3.5 hours"
- "Can I fit all my work in this week?"

▋ How to get in sync
- Be honest about how long each ticket really took. It's fine if your estimates are way off at first. They get better the more you log
- When it asks "Why did this take longer than you estimated?", one sentence is enough. Your next estimate is based on it

▋ What you need to do
- When something comes up, have it open a ticket
- When you finish, tell it how long it took

### Daily reflection: a mirror for every day

> 🚧 Work in progress: there's no screen for reading reflection reports yet. For now, reflections go into the journal file and show up in the dashboard's "Today's log."

![On the left, Hannah does her daily reflection on her phone; on the right, the dashboard's "Today's log" is filled in](docs/images/role-reflection.png)

*Left: your daily reflection on your phone. Right: "Today's log" is filled in.*

▋ What it does
- Goes over your day with you, one question at a time: what you got done, where you got stuck, how this week's focus is going, how to plan tomorrow
- Then the other hats pitch in: the scheduler plans tomorrow, the diet coach plans tomorrow's meals, the bookkeeper reports today's spending, the exercise coach checks tomorrow's workout
- It's a mirror: it shows you what happened and leaves the conclusions to you. When you realize something, it drafts a life rule. Nothing is saved until you say yes
- Copies the first line of your morning freewriting (how you slept) into [[How to Sleep Well]]
- Ask "Why have I been sleeping badly / gaining weight / so tired lately?" and it compares the good stretch with the bad days line by line (see Example 1)
- Saves any thought, idea, or finished task you mention during the day to today's journal

▋ What you'll see on the dashboard

- "Today's log": today's thoughts, ideas, and what happened
- "Unfinished": what didn't get done and moved to tomorrow

▋ What you can say
- "Let's do the daily reflection"
- "Just thought of something: …"
- "Why am I sleeping so badly lately?"

▋ How to get in sync
- Tell it when you like to reflect. Hannah, the sample user, found that reflecting right before bed kept her mind racing, so she does it on her phone on the train home now
- Be honest about where you're really stuck. It writes down exactly what you say

▋ What you need to do
- Spend 10 to 20 minutes a day answering its questions
- Freewrite for a few minutes every morning, starting with how you slept (`002 Freewriting/`)

### Sunday review: a mirror for every week

> 🚧 Work in progress: there's no screen for reading review reports yet. For now, reports are saved as files, and next week's focus shows up in the dashboard's "Next three weeks."

![On the left, Hannah does her review on her phone; on the right, the dashboard's "Next three weeks" has next week planned](docs/images/role-review.png)

*Left: your review on your phone. Right: "Next three weeks" has next week planned.*

▋ What it does
- Goes over what actually happened this week: schedule, journal, food, workouts, sleep, spending totals, finished tickets
- Flags tickets that keep getting pushed back and suggests how to get them moving
- Goes through the week's lessons with you one by one: should each one become a rule or go into a skill?
- Updates the Road Map, plans next week, and saves a review report in `001 Life Log/Weekly/`

▋ What you'll see on the dashboard

- "Next three weeks": the focus for this week and the two after it
- "This week's calendar": next week, once it's planned

▋ What you can say
- "Let's do the Sunday review"

▋ How to get in sync
- This is when rules get updated and next week gets planned. Tell it what matters most to you this week and it'll start there

▋ What you need to do
- Set aside an hour or two every Sunday and answer its questions one at a time

## Examples

These show how the vault actually works: which files the assistant writes each day, how they connect, and how one correction becomes a rule.

In every example, Hannah only does two things: talks to the assistant on her phone and looks at the dashboard. She never has to open the files unless something breaks. To see what the assistant actually wrote, check "Files used in this example" at the end of each example's full write-up. The repo has nine days of Hannah's schedules, food logs, journals, freewriting, spending, and tickets, so you can follow one event across different files.

Hannah, the sample user, is 32 and works in marketing at an e-commerce company in Chicago. She does freelance illustration on the side and climbs Tuesday and Thursday nights.

### 1. Why am I sleeping so badly lately?

![On the left, Hannah asks why she's sleeping so badly; on the right, the dashboard's "Second priority" shows the two fixes to test tonight](docs/images/case-sleep.png)

*Left: she asks why she's sleeping so badly. Right: "Second priority" shows the two things to test tonight.*

On the morning of March 9, Hannah's freewriting said she'd slept terribly, and her watch put her recovery at 22. She had a list of suspects: the cold medicine, the boba, climbing too late, chatting with the assistant too late, work stress.

She asked: "Why am I sleeping so badly lately? I slept great in February."

The assistant found her best stretch in [[How to Sleep Well]]: February 14 to 23, nine good nights out of ten. It compared those days with the last few days of schedules, food logs, journals, spending, and watch data, and checked each suspect:

- Climbing too late: backed up. In February she always started at 7 PM and slept well. She climbed until 9 PM on 3/2 and 10:30 PM on 3/8, and slept badly both nights. On 3/4 she climbed at 7 as usual and slept great
- The boba: backed up, but something else always happened those nights too. Of the four nights she had a sugary drink after 3 PM, three were bad and one was so-so
- The cold medicine: not enough evidence. She'd taken it once, on a night when four other things happened. But the label says it "may cause sleeplessness or a racing heart," and she woke around 4 AM with her heart pounding, so the assistant suggested asking a pharmacist about the evening dose
- Chatting too late: only one night, so not enough evidence. But on the three nights she pushed her daily reflection to right before bed, she slept so-so or badly
- Work stress: doesn't fit. She was just as busy on 3/4, but left on time, climbed at 7, and slept great

It also flagged things she hadn't listed: her last bite of the day (always before 9 PM in February, but 9:40, 10:30, and 10:50 PM on the three recent bad nights), her phone in the bedroom, two beers at the team dinner on 3/5, and drawing line art right before bed on 3/3.

It made one suggestion and left the call to her: tonight, test the two February habits she'd broken this week (phone stays in the living room, last bite before 9 PM) and see what tomorrow morning shows. She said OK, and the assistant added it to the "Next experiment" box in [[How to Sleep Well]].

Full conversation: [docs/examples/01 Why am I sleeping so badly lately.md](docs/examples/01%20Why%20am%20I%20sleeping%20so%20badly%20lately.md)

### 2. Fix it once and it stays fixed

![On the left, Hannah says the post office was closed; on the right, the dashboard's "Today's schedule" has already been fixed](docs/images/case-post.png)

*Left: she says the post office was closed. Right: "Today's schedule" is already fixed.*

On March 3, the assistant scheduled "Mail the contract to the cafe" for 5 PM. Hannah got to the post office right at 5, just as it closed.

When she told the assistant, it didn't just apologize. It added two life rules to [[About Me]]:

- For anything with business hours, check every time it's open that day and schedule it in the earliest slot that fits her route
- When something earlier in the day changes, recheck every later item with business hours to see if it can move up

The next day, it put the contract on her lunch break, and she mailed it from the post office near work. The rule is now on the "scheduling checklist," so it gets checked every time the assistant plans her day.

The full story: [docs/examples/02 Fix it once and it stays fixed.md](docs/examples/02%20Fix%20it%20once%20and%20it%20stays%20fixed.md)

### 3. I said two hours. It took three and a half

![On the left, Hannah says she finished a ticket; on the right, that ticket's building goes up on the dashboard's "Today's map"](docs/images/role-work.png)

*Left: she says a ticket is done. Right: its building goes up on "Today's map."*

Hannah took a menu illustration job for a cafe and split it into three tickets: sketches, line art, and color. She guessed 2 hours for the line art. It took 3.5.

When she finished, the assistant asked: "This one took 1.5 hours longer. What took longer than you expected?" She said there was way more detail than in the sketches. It saved that as the retro and added "Line art takes 1.75× as long as sketches" to the "Work rules of thumb" in [[Work Habits]].

For the last ticket, color, it estimated from the two finished ones instead of guessing.

The full story: [docs/examples/03 I said two hours. It took three and a half.md](docs/examples/03%20I%20said%20two%20hours.%20It%20took%20three%20and%20a%20half.md)

### 4. Starving after the gym, then wide awake

![On the left, Hannah does her daily reflection on her phone; on the right, the dashboard's "Today's log" is filled in](docs/images/role-reflection.png)

*Left: her daily reflection on her phone. Right: "Today's log" is filled in.*

On March 2, Hannah worked late, so climbing got pushed to 7:30 PM. She got home starving, didn't eat dinner until 9:40, and tossed and turned all night.

In the daily reflection, the assistant just laid out that day's timeline without drawing any conclusions. Hannah spotted it herself: "I think I went too long without eating, and then after dinner I was totally wired." The assistant drafted a life rule, she said OK, and it went in: eat half your dinner before climbing, have a Fairlife protein shake after, and finish your last bite before 9 PM.

Now the diet coach follows that rule when it plans dinner, and the scheduler follows it when it plans climbing.

The full story: [docs/examples/04 Starving after the gym, then wide awake.md](docs/examples/04%20Starving%20after%20the%20gym,%20then%20wide%20awake.md)

### 5. Cook with what's in the fridge

![On the left, Hannah sends a photo of her fridge; on the right, the dashboard's "Shopping list" has what's missing](docs/images/case-fridge.png)

*Left: she sends a photo of her fridge. Right: the "Shopping list" has what's missing.*

Late in the afternoon on March 3, Hannah sent the assistant a photo of her fridge. It logged everything in [[Fridge and Shopping List]] and saw that two chicken breasts and half a head of cabbage needed to be used soon. So it pushed back the air fryer salmon (it's frozen, so it'll keep) and swapped in Instant Pot chicken and cabbage, which uses up both. It planned two servings, so the second covers dinner after climbing the next day.

It also told her why it'd taste good: the chicken juices drip into the cabbage underneath, and the savory-sweet oyster sauce plays off the cabbage's natural sweetness. She was out of eggs, protein shakes, and greens, so it made her a Trader Joe's list and timed the trip so she could start the Instant Pot, go shopping, and get home just as dinner was ready.

The full story: [docs/examples/05 Cook with what's in the fridge.md](docs/examples/05%20Cook%20with%20what's%20in%20the%20fridge.md)

### 6. Nine sugary drinks in one week

![On the left, Hannah does her review on her phone; on the right, the dashboard's "Next three weeks" has next week planned](docs/images/role-review.png)

*Left: her review on her phone. Right: "Next three weeks" has next week planned.*

In the Sunday review, the assistant went over the week's spending and pointed out that Hannah had nine sugary drinks, almost $60 worth. Her spending principles say two a week, max. Three were after 3 PM, and she slept badly on two of those nights.

No lecture, just those facts side by side. Hannah decided to add "No caffeine after 3 PM" to her life rules.

The full story: [docs/examples/06 Nine sugary drinks in one week.md](docs/examples/06%20Nine%20sugary%20drinks%20in%20one%20week.md)

## Getting started

You'll chat with the assistant in Claudian at your computer or in the Claude app on your phone (Remote Control), and keep an eye on the Life Dashboard. The plugins you need come with the vault and turn on when you open it in Obsidian:

- Claudian: the chat window for the assistant inside Obsidian (it runs Claude Code behind the scenes)
- Dataview: powers the Life Dashboard
- BRAT: keeps Claudian up to date every time you open Obsidian

Do these steps once, in order. It takes about 15 minutes.

▋ Step 1: Install Claude Code

![Paste one command into Terminal, then type claude to log in](docs/images/install-terminal.png)

*Paste one command into Terminal, then type `claude` to log in.*

1. Open Terminal on your Mac (Applications → Utilities)
2. Paste this and press Return:

	```
	curl -fsSL https://claude.ai/install.sh | bash
	```

3. When it finishes, quit Terminal and open a new window. Type `claude`, press Return, and follow the prompts to log in to your Claude account (you'll need a paid plan)
4. Once you see the Claude Code screen, close Terminal. You'll use Claude Code inside Obsidian from here on

▋ Step 2: Install Obsidian

![Download it from obsidian.md](docs/images/install-obsidian-download.png)

*Download it from obsidian.md.*

Download and install it from [obsidian.md](https://obsidian.md).

▋ Step 3: Download this vault

![Click the green Code button, then Download ZIP](docs/images/install-download-zip.png)

*Click the green Code button, then Download ZIP.*

1. At the top of this page, click the green "Code" button → "Download ZIP"
2. Unzip it, rename the folder "life-zen-en", and move it to your Documents folder

(Or, if you use git: `git clone https://github.com/chiukaun/life-zen-en.git life-zen-en`)

▋ Step 4: Open it in Obsidian

![Choose "Open folder as vault," then pick the life-zen-en folder](docs/images/install-open-vault.png)

*Choose "Open folder as vault," then pick the "life-zen-en" folder.*

1. Open Obsidian, choose "Open folder as vault," and pick the "life-zen-en" folder
2. When Obsidian asks whether you trust the author, choose "Trust author and enable plugins"

	![Choose "Trust author and enable plugins"](docs/images/install-trust.png)

	*Choose "Trust author and enable plugins."*
	No prompt, and no plugins showing up? Go to Settings → Community plugins → "Turn on community plugins"
3. The plugins turn on automatically. Nothing else to install

▋ Step 5: Say hi to the assistant in Claudian

![Hannah says "hi" to the assistant in Claudian on the right; it explains this is Kaun's system and that it'll adapt to you, then starts the six setup questions](docs/images/install-claudian.png)

*Screenshot: say "hi" in Claudian on the right. The assistant explains this is Kaun's system and that it'll adapt to you, then starts its six questions.*

1. Click the Claudian icon in the left ribbon to open the chat (or press Cmd+P and type "Claudian")
	If Claudian can't find Claude Code, open Claudian's settings and set the Claude Code path to `~/.local/bin/claude`
2. Say "hi"
3. It'll notice Hannah's sample files are still in the vault and offer to set things up. Then it gets to know you in six questions: the basics, your body and goals, your tastes, your workouts and daily routine, money and work, and where your tickets should live
4. When it's done, it moves the sample files into `999 Sample Archive/` and replaces them with yours
5. From then on, just talk to it in Claudian: "Plan tomorrow for me," "Had a Chipotle burrito bowl for lunch, $14," "Done with my workout," "Finished this ticket, took 3 hours," "Let's do the daily reflection."

The assistant has full permissions in this vault. It reads and edits files and runs commands without asking each time, and it can even rewrite its own playbook (the skills, CLAUDE.md, and other system rules). That's how it reshapes itself around you. Its rule: if it can be undone, it just does it. If it can't, it asks first. Spending money, sending anything out, deleting things for good, and uploading to the cloud always need your OK. Claudian uses Claude's Opus model by default. To make your usage go further, switch to Sonnet in Claudian's settings.

▋ Step 6: Open the Life Dashboard

![What the Life Dashboard actually looks like when you open it in Obsidian](docs/images/install-dashboard-real.png)

*Screenshot: the Life Dashboard in Obsidian. With no data of your own yet, it shows one of Hannah's sample days.*

In Obsidian's file list on the left, click `Life Dashboard.md` and switch to Reading view (the book icon, top right).

▋ Step 7: Talk to the assistant from your phone too

To reach the assistant on your home computer from your phone:

1. On your always-on computer, open Terminal and paste these two lines (if you put the folder somewhere else, change the path in the first one):

	```
	cd ~/Documents/life-zen-en
	claude --remote-control --permission-mode bypassPermissions
	```

	![On the left, Hannah texts the assistant from her phone; on the right, the dashboard updates to match](docs/images/install-remote.png)

2. A QR code shows up in Terminal. Scan it with your phone, or open the Claude app → "Code" → pick this session
3. Now whatever you type on your phone goes to the assistant at home, and its changes show up right away on your computer and the dashboard
4. Keep the Terminal window open and don't let the computer sleep (System Settings → Energy, turn on "Prevent automatic sleeping when the display is off"). If the computer restarts, do step 1 again

## What's in the folder

```
CLAUDE.md                The assistant itself: who it is, how it sorts your messages, where data lives
Life Dashboard.md        The Life Dashboard: open it in Obsidian, it's calculated live from the files below
.obsidian/               Obsidian settings and plugins (Claudian, Dataview, BRAT), ready when you open it
.claude/skills/          Nine skills: how each hat does its job
000 SYSTEM/              About Me (your profile, life rules, scheduling checklist), Assistant Principles, Sensitive Data Rules, Skill Rules
001 Life Log/            Schedule, Journal, Food, Weekly, Workouts, one file per day
002 Freewriting/         Your morning freewriting; the first line is how you slept
003 Life Notes/          Road Map, daily rhythm, the sleep note "How to Sleep Well", nutrition targets, usual foods, fridge, spending principles, work habits…
004 Work/                The ticket board, plus one file per ticket
005 Spending/            One spending log per month; itemized amounts live only here
006 Recipes/             The recipes the diet coach plans meals from
999 Templates/           A blank template for every kind of file
scripts/                 Optional: schedules for the 9 AM questions and hourly automatic backups
docs/examples/           The full stories behind the examples above
```

The nine skills:

| skill | Hat | When it's used |
| --- | --- | --- |
| itinerary | Scheduler | Planning your schedule, changing it, finding places |
| diet-coach | Diet coach | What you ate, what to eat, waist, fridge, groceries |
| bookkeeper | Bookkeeper | What you spent, how much this week, spending principles |
| exercise-coach | Exercise coach | Today's workout, finished a workout, recovery score, changing the plan |
| work-pm | Work PM | Starting work, finishing a ticket, estimating hours, planning the work week |
| backup | Backup | Only when you ask: backs up the vault to your own private GitHub repo |
| get-to-know | Get-to-know questions | Three questions a day for the first 30 days, writing down your context and preferences |
| daily-reflection | Daily reflection | Looking back every night, logging thoughts, helping you figure out what's off |
| weekly-review | Sunday review | Every Sunday: reviewing the week and planning the next one |

## Help make it better

This is still in development. Two ways to help:

▋ Report a problem: open an issue

Issues are this repo's message board. If something seems off, the assistant got something wrong, or the instructions are confusing, go to [Issues](https://github.com/chiukaun/life-zen-en/issues), click "New issue," and say what happened and what you expected. No coding needed.

▋ Fix it yourself: send a pull request

A pull request (PR) means "I made a fix. Want to pull it in?" Here's how:

1. Click "Fork" at the top right of this repo to copy it to your GitHub account
2. Make your changes in your copy: skills, docs, bug fixes, anything
3. GitHub will show a "Contribute → Open pull request" button. Click it and say what you changed and why
4. If I like it, I'll merge it, and everyone who downloads it after that gets your fix

Not comfortable with GitHub? Tell your assistant "I want to send this change to Life Zen as a pull request," and it'll walk you through it.

## License

MIT. Use it, change it, have at it.
