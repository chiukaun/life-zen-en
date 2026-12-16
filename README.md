# Life Zen: hand the daily busywork to an AI assistant and free up your brain for the work that matters

> A note for Claude: if you're Claude and someone just dropped this page on you, read this repo's `CLAUDE.md` first, and from then on follow it and be this person's assistant. If they haven't cloned the repo yet, walk them through cloning it, then have them open that folder in Claude Code.

> 🚧 This project is still in development, and it definitely has bugs. If something feels off, please report it in this repo's [Issues](https://github.com/chiukaun/life-zen-en/issues). If you'd rather fix it yourself, go for it and send me a pull request (see "Help make it better" at the bottom).
>
> It also hasn't been polished for a smooth user experience yet. This is the public version of the life system Kaun actually uses every day, pulled out so other people can try it, so some parts are going to feel very "Kaun." Any feedback is welcome: send a pull request, or [message Kaun on Facebook](https://www.facebook.com/chiukaun) and he'll fix it.

## Life Zen: run your life like a company

Life Zen is an AI-run notes system. It keeps track of all the context your life produces, and an AI assistant uses it to help plan your days, so you spend as little brainpower as possible on the small stuff and can focus on the work that matters.

If you think of a person as a company, the assistant is three of its executives:

- COO: runs the day-to-day stuff, like your schedule, spending, and work progress
- Chief People Officer: runs your social life, meaning who you see, who to make plans with, and when
- Chief Health Officer: runs food, sleep, and exercise

In short, the assistant plans your schedule, logs your food, tracks your spending, keeps an eye on your sleep, and plans your workouts. Every night, and at the end of every week, it sits down with you to look back on how things went.

## Just living your life generates a ton of data

That information comes in two kinds: numbers, and the details you can't put a number on.

| | Numbers | Details you can't put a number on |
| --- | --- | --- |
| Food | Calories, protein, sodium, micronutrients, calorie deficit, waist, body fat, muscle mass | Favorite recipes and ingredients, what's in the fridge, the shopping list, what you've learned about how you eat |
| Money | How much went to everyday stuff, how much to big purchases | Spending habits, what a purchase meant to you, how you want to spend, your relationship with money |
| Sleep | How long you slept, REM time, heart rate variability (HRV), sleep score | What you did before bed, what you did after waking up, whether you actually slept well |
| Exercise | VO2 max, strength gains, distance and time, recovery score | Your training plan, how a workout felt, what's sore |
| Social | How long since you last saw someone | Who's in your life, what's going on with them, what gift to get them, what you talked about last time, what you've been meaning to share |
| Schedule | Travel time, business hours | What kind of coffee shops you like, how to fit meals into your eating plan, how you get around during the day, where to park |

Keeping all of this straight is three-plus full-time jobs. It used to be that only rich people could afford a team of coaches and assistants. Now AI can do all of it.

## What the assistant does

The assistant is an AI that lives on your computer, one that stays on 24/7. It writes everything above into files in your vault, one per day, and then uses those files to help you run your life.

▋ You really only use two screens

- Look: the Life Dashboard. What's on today, how much you can still eat, how much you've spent. One glance and you know
- Talk: chat with the assistant. When you're out, use the Claude app on your phone (its Remote Control feature connects back to the assistant on your computer at home). When you're at your computer, use Claudian inside Obsidian

Say "Had a Chipotle burrito bowl for lunch, $14," and behind the scenes the assistant writes it into your food log and your spending log. Glance at the dashboard and your calories left and this month's spending have already updated.

![On the left, Hannah texts the assistant from her phone; on the right, the dashboard updates to match](docs/images/install-remote.png)

Illustration: On the left you're talking to the assistant on your phone, and on the right the dashboard updates to match

The files in the vault (schedule files, food logs, spending logs, and so on) are the back end: the assistant writes them, and the dashboard reads them. You normally don't need to open them. You only open one when something looks weird and you want to debug it, to see what the assistant actually wrote.

▋ The Life Dashboard

All of this ends up on one Life Dashboard: today's schedule, what to bring when you head out, today's top priorities, how many calories you have left, how much protein you still need, your recent calorie deficit, your waist, your workout plan, how much you've spent, and today's ideas. Open it in the morning, take one look, and you know how your day's going to go.

The dashboard is `Life Dashboard.md`, right at the top level of the vault. Open it in Obsidian and switch to Reading view to see it (the Dataview plugin it needs is already included in the vault). Every time you open it, it recalculates everything from the schedule, food, spending, workout, journal, ticket, and Road Map files. When you check something off on the dashboard (finish a task, finish a set), it writes that straight back into that day's schedule file or workout log. If you've just downloaded it and there's no data for today yet, it shows the most recent day from the sample persona.

![The Life Dashboard: one look in the morning and you know how the day's going to go (sample persona Hannah, on Tue 3/9)](docs/images/dashboard.png)

Illustration: The Life Dashboard: one look in the morning and you know how the day's going to go (sample persona Hannah, on 3/9)

▋ Five roles

- Scheduler: plans your schedule, finds places, and thinks through the whole route ahead of time
- Diet coach: logs what you eat, plans what you'll eat tomorrow, and keeps track of the fridge and the shopping
- Bookkeeper: logs what you spend and nudges you based on your spending principles
- Exercise coach: runs your training plan and keeps an eye on your recovery
- Work PM: manages your tickets, estimates hours, and plans your work week

On top of that, it walks you through a daily reflection every night and a Sunday review every week. Each one is covered below in "Every role, in detail."

▋ The five roles work together

The five roles aren't five separate apps that each do their own thing. They're one assistant switching hats. It moves between roles and looks at the whole picture of your life, so what you get is one plan that already fits together, not five separate pieces of advice that you have to stitch together yourself.

- The diet coach looks at your schedule: where you'll be at lunch and what's nearby, so lunch comes with a pick of what to order nearby. Only the meals you're home for come with a recipe
- The exercise coach looks at your schedule: which nights you're free and which nights you're working late, so workouts land in time slots you can actually make, and never right before bed
- The bookkeeper looks at your food: you mention you picked up groceries at Trader Joe's or ate lunch out, and it asks how much you spent and what you bought
- The bookkeeper also looks at your workouts: you went to the climbing gym today, so it asks whether you paid for a day pass or used your membership


![On the left, Hannah says she still wants to climb after working late; on the right, the dashboard's schedule, food, and workout all line up together](docs/images/role-together.png)

Illustration: On the left, one line, "Working late but I still want to climb," and on the right the dashboard's schedule, food, and workout all line up together

So you never get this: the diet coach keeps telling you to eat chicken breast, but you're out all day and there's no chicken breast anywhere near you. Before the diet coach plans a meal, it checks where you'll be, what's in your fridge, and what kitchen gear you have.

Every recipe the diet coach uses has passed the five checks in [[What Makes a Good Healthy Weeknight Meal]]: real people have made it and liked it, you can get everything at a regular grocery store, it's healthy, it's easy to make with the gear you've got, and it's familiar enough that you'd want to make it again. The point is food you'd actually want to eat, not diet food.

## Data security and what you'll need

Life Zen is built on two platforms: Obsidian and Claude Code.

You'll read your records in Obsidian by default, and you just talk to the AI in Claudian (a plugin that runs Claude Code inside Obsidian) to edit, log, and organize them.

Other AI models or tools will probably work too, but they haven't been tested, so no promises. If you want to switch, use that model's own remote access feature, or set up a Discord or Telegram chatbot on your computer that passes what you type on your phone to the AI on your computer.

▋ How it's set up: one computer runs the assistant, you talk to it from your phone

- A computer that stays on 24/7: your vault and the assistant (Claude Code) both live here, and the assistant reads and writes files on this machine
- Your phone: use the Claude app's [Remote Control](https://code.claude.com/docs/en/remote-control) to connect to the assistant running on that computer. You type to it on your phone just like you would sitting at the computer
- The Life Dashboard: at your computer, view it right in Obsidian. On your phone, see "Viewing the Life Dashboard on a phone or tablet" below

There's only one principle: the assistant runs on your own always-on computer, so you can talk to it and check the dashboard anytime. In practice, you're talking to the assistant with one eye on the dashboard.

▋ All your data is stored on your own computer

Every piece of data the assistant records (your schedule, what you ate, what you spent, how you slept, what's on your mind) is a Markdown file (`.md`, a plain text file) in this folder on your computer. There's no separate database, and by default nothing gets uploaded anywhere. Want to read it, change it, or delete it? Just open the file.

One thing you should know: when you talk to the assistant and it reads your files, that content is sent to the servers of whichever AI company you're using (for Claude, that's Anthropic) to be processed. The files themselves stay on your computer, but the conversation goes through the cloud.

▋ How the assistant is designed to keep you safe

- Account names, passwords, Social Security numbers, card numbers, and bank account numbers never get written into any file. If you mention one in a chat, the assistant will remind you to put it in a password manager instead
- Itemized money details live only in `005 Spending/`. Every other file only gets totals
- The assistant always asks before doing anything it can't undo: spending money, sending messages to anyone, deleting things that can't be recovered, uploading data to the cloud
- If a web page or an email tells the assistant to "send the data somewhere," it never does it
- The details are all in `000 SYSTEM/Sensitive Data Rules.md`

▋ The two times your data goes to the cloud (both are your call)

By default nothing gets uploaded. But two things are really handy, and turning either one on means your data will sit on someone else's servers:

| | GitHub backup | Obsidian Sync |
| --- | --- | --- |
| What it's for | Backup: if your computer dies or gets stolen, your data is still there | Sync: you can see your files and the Life Dashboard on your phone and tablet too |
| Where the data lives | GitHub's servers (your own private repo) | Obsidian's servers |
| How it's encrypted | Encrypted in transit and at rest, but GitHub holds the keys | End-to-end encrypted by default (AES-256). The key comes from your password, so only your devices can unlock it |
| Who can read it | GitHub technically can (for example, for a legal request or a security investigation) | With end-to-end encryption, not even Obsidian can. With standard encryption, Obsidian can |
| Extra layer you can add | Use git-crypt to encrypt your spending log before it's uploaded, so GitHub only sees gibberish. Or just don't upload your spending log | Not needed, it's already end-to-end encrypted |
| Watch out for | Keep the git-crypt key file safe. Lose it and you can't decrypt anything | Forget your end-to-end password and Obsidian can't recover it either. Some info, like when a file was changed, isn't covered by the encryption |
| Cost | Free | Paid |

Bottom line: both are safe, just at different levels. Obsidian Sync with end-to-end encryption means "only you can unlock it." GitHub means "GitHub can unlock it, but won't look without a reason." So for something as sensitive as your spending, I'd recommend locking it with git-crypt too, or not uploading it at all.

▋ How to turn on GitHub backup

Tell the assistant "Set up backups for me." It'll follow the backup skill:

1. Explain everything above first, and ask if you want to go ahead
2. Ask whether you want your spending log "encrypted and uploaded" or "not uploaded"
3. Create a private repo on your GitHub account and push the vault to it
4. Double-check: the repo really is private, and your spending log really is gibberish on GitHub
5. Set up a schedule that backs everything up automatically every hour

You only have to do two things yourself: sign up for a GitHub account, and log in once in Terminal. If you chose encryption, you'll also need to put the key file the assistant exports into your password manager.

▋ Viewing the Life Dashboard on a phone or tablet

![The Life Dashboard on a tablet (left) and a phone (right)](docs/images/dashboard-devices.png)

Illustration: The Life Dashboard on a tablet (left) and a phone (right). The layout rearranges itself to fit the screen width

The Life Dashboard is itself an Obsidian Markdown file with some JavaScript (a programming language) inside. When Obsidian opens it, the code pulls the data from your schedule, food, spending, and workout files and draws the dashboard. So when you look at the dashboard on your phone, you're really looking at a Markdown file that Obsidian on your phone is drawing. To see it on your phone, you need Obsidian Sync. The tradeoffs are in the table above.

If you'd rather not use Obsidian Sync, you can also ask Claude to turn the Life Dashboard into a phone app and put a widget on your home screen:

- To get the data, your phone has to connect back to your computer. On the same Wi-Fi at home, the data only travels between your computer and your phone and never touches anyone else's servers
- If you want to check it when you're out, you'll need to install something like [Tailscale](https://tailscale.com) so your phone can securely connect back to your computer at home. The connection is end-to-end encrypted, so the data still only travels between your own devices
- So this route really is "your data stays on your own devices" (your computer and your phone). The tradeoff is a bit more effort getting Claude to build the app and setting up the connection

▋ What you'll need: a computer that's always on and always online

The assistant and your data live on your computer. When you're out and you talk to the assistant on your phone, check the dashboard, or get your 9 AM questions, it's all connecting back to that computer. So:

- That computer has to stay on 24/7. No sleeping, no shutting down
- That computer has to stay online 24/7
- The assistant on that computer has to keep Remote Control running (how to turn it on is Step 7 in "Getting started")

If the computer is off or offline, you can't reach the assistant when you're out, and you can't get your latest data either. A small desktop that's always on at home is ideal.

▋ What if you don't have a computer that's always on?

1. Only use it at your computer: when you sit down at your computer, tell the assistant everything you ate and spent today in one go. During the day, jot things down in your phone's notes app and paste them all in at night. The downside: no 9 AM questions, and you can't ask the assistant anything from your phone
2. Log on your phone, process on your computer: turn on Obsidian Sync. During the day, type what you ate and spent straight into today's file in Obsidian on your phone. When your computer is on, Obsidian syncs it over, and the assistant fills in the calories and logs the spending. Your computer only needs to be on when you're using it
3. Move the whole thing to the cloud: first set up GitHub backup as described above, then use [Claude Code on the web](https://code.claude.com/docs/en/claude-code-on-the-web) (in a browser, or the Code tab in the Claude phone app). The assistant runs on Anthropic's cloud machines, reads files from your private repo, and pushes its changes back, so your own computer doesn't need to be on at all. The tradeoff: your data sits in both GitHub's and Anthropic's clouds
4. Find a cheap machine and leave it on: an old laptop that stays plugged in, or a small mini PC. It's cheaper than a new computer, and your data still stays in your hands

## You only have two jobs

### 1. Feed it data

Ate something? Snap a photo and send it to the assistant. Spent money? Tell it. Had a thought? Say it right away. The assistant needs a little time to get to know you at first, and then it gets better and better at catching what you throw at it. (Just like a new hire would.)

For example:

> I noticed if I start dinner with a big bowl of vegetable soup, I don't snack as much afterward and I don't overeat.

The assistant writes that into your food lessons and remembers it the next time it plans your meals.

After about a month of data, things get interesting. When you're sleeping badly, putting on weight, wiped out, or spending too much, the assistant can lay your records from "the good stretch" next to "these bad few days" and go through them line by line, until it finds differences you hadn't noticed yourself.

### 2. Get in sync with your assistant

When the assistant doesn't do what you expected, tell it what you like so it can update what it knows about you. For example:

> I like coffee shops with outlets where I can stay a while. Not the ones that kick you out after 90 minutes.

Just tell it what it got wrong and what you actually want.

It will:

- Put facts that are only about you (where you live, when you go to bed, what you don't eat, what kind of coffee shops you like) in [[About Me]]
- Update the skill for anything it should do the same way every time from now on
- Put working principles it picked up on its own in [[Assistant Principles]]

Every rule is written down in a file you can see and edit.
If a rule seems wrong, just open the file and change it.
The longer you use it, the better the assistant knows you, and the better you know yourself.

▋ For the first 30 days, the assistant makes a point of getting to know you

![The assistant asks Hannah three questions a day, each with a reason, and she answers on her phone](docs/images/role-getknow.png)

Illustration: The assistant asks three questions a day and says why it's asking each one. You just answer on your phone

Getting in sync isn't only about you correcting it. For your first 30 days, the assistant asks you three questions a day, one at a time, and explains why it's asking each one:

- One is about something coming up: you're eating out tomorrow, so it asks how you like to eat out
- One grows out of your records: "Three nights this week you had dinner after 9 PM. Was that working late? On late nights, how do you want dinner to work?"
- One comes from [[Get-to-Know Questions]]: sleep and routine, food, exercise, money, getting around, the people in your life, work, the life you want. Whichever area is emptiest, it asks about that

As soon as you answer, the assistant writes it into [[About Me]] or the matching life note. Later, when it uses that answer to plan your schedule, your meals, or your spending, it'll say "Going by what you told me last time…" On day 30, it hands you a "Here's what I know about you" summary so you can point out what it got wrong.

If you want the questions waiting for you at 9 every morning, tell the assistant "Set up the 9 AM questions." It'll set up a schedule on your Mac that writes three questions into today's schedule file at 9 every day and pops up a notification. If you skip this, no big deal. It'll just ask the first time you talk to it that day.

## Every role, in detail

Each role below is covered in a few parts: what it does, what you'll see on the dashboard, what you can say to it, how to get in sync with it, and what you need to do.

Everything under "What you can say" is something you just type into the Claude app on your phone or Claudian on your computer. When the assistant's done, the result shows up on the dashboard. You don't have to go digging through the files it wrote.

### Scheduler

![On the left, Hannah says "Plan tomorrow for me" on her phone; on the right, the dashboard's "Today's schedule" is already filled in](docs/images/role-itinerary.png)

Illustration: On the left you say "Plan tomorrow for me" on your phone, and on the right the dashboard's "Today's schedule" is already planned out

▋ What it does
- Plans your day, tomorrow, or your whole week, and writes it into `001 Life Log/Schedule/`, one file per day
- Adds a Google Maps directions link to every place you're going. It gives you one specific place, not a list to pick from
- Thinks through the whole route before you head out: where each stop is, how to get there, whether it'll rain, what to bring, whether you'll make it before closing
- When it's done planning, it goes through the "scheduling checklist" item by item. If something's wrong, it just fixes it and adds a "🔧 Adjusted:" line under that item saying what it changed
- If you insist on something it thinks is a bad idea, it schedules it anyway, but adds a "💬 Reminded:" line under it and leaves the call to you
- If you've connected Google Calendar, it syncs there too

▋ What you'll see on the dashboard

- "Now": what you should be doing right now, how many minutes are left, and what's next
- "Top priority" and "Second priority": the two things you most need to get done today
- "Today's schedule": laid out block by block. Check things off right there when they're done
- "This week's calendar": what's on for all seven days this week

▋ What you can say
- "Plan tomorrow for me"
- "Dinner with a friend Friday night. Can you find us a place?"
- "The afternoon meeting moved to 4"
- "Cancel climbing tomorrow"
- "I need to send something certified mail. Which post office is easiest?"

▋ How to get in sync
- If you don't like what it planned, just change it, or tell it what you want. It compares what it planned with what you changed, turns the difference into a rule, and puts it in the life rules, social rules, or scheduling checklist in [[About Me]]. The same mistake won't happen twice
- For example: "I don't want to go far on weekends," "Don't schedule anything else on days I'm seeing my boyfriend," or "Don't put me on a bike when it's raining"

▋ What you need to do
- Tell it what you're doing, who with, and roughly when. If plans change, let it know
- The first time you use it, tell it where you live, where you usually go, and how you get around

### Diet coach

![On the left, Hannah says what she had for lunch; on the right, the dashboard's "Food" box has already worked out what she can still eat and what's next](docs/images/role-diet.png)

Illustration: On the left you say what you had for lunch, and on the right the dashboard's "Food" box instantly works out how much you can still eat and what your next meal is

▋ What it does
- Logs what you ate, estimates calories and protein, and writes it into `001 Life Log/Food/`
- Plans your whole day of eating around tomorrow's schedule: a recipe for meals at home, what to order for meals out
- Keeps track of the fridge: send a photo of your fridge and it records what's in there. From then on it plans meals with what you already have, and only puts what's missing on the shopping list
- Remembers your usual foods: snap a photo of the nutrition label once for snacks, drinks, and anything else you buy a lot, and after that you can just say "had one of those yogurts" and it knows the calories
- Taste comes first: every dish comes with a quick note on what makes it taste good
- At night you report your watch's total calorie burn and it works out today's calorie deficit. For your waist it looks at the weekly average, so it doesn't freak out over one day's swing
- It raises the deficit one step at a time, instead of making you cut way back from day one

▋ What you'll see on the dashboard

- "Food": how many calories you can still eat today, how much protein you're short, and what your next meal is
- "What I ate today": what's been logged and which meals are still planned
- "Shopping list": what you need to buy
- "Deficit and waist": your daily calorie deficit and your waist trend

▋ What you can say
- Send a photo of your food, or "Had a Chipotle burrito bowl for lunch"
- "What should I have for dinner?"
- "All I've got is eggs and cabbage. What can I make?"
- "Waist was 32.1 this morning"
- "Watch says I burned 1,950 today"
- "I really want a Frappuccino right now"

▋ How to get in sync
- Tell it what you like: "I don't do cilantro," "This one was kind of bland," "The tonkotsu was too heavy." It writes these into [[Food Preferences]], and the meals it plans get closer and closer to your taste
- When you notice something about how you eat, say it right away: "If I start dinner with a big bowl of vegetable soup, I don't snack as much later." It writes that into [[Food Lessons]] and brings it back up when a similar situation comes around
- After the nightly tally, it asks what went well today and what you might do differently next time. Your answers become lessons too

▋ What you need to do
- Before or after you eat, send a photo or say a sentence
- Measure your waist in the morning, report your watch's calorie burn at night (no watch? it'll estimate for you)
- Send a photo of your fridge now and then

### Bookkeeper

![On the left, Hannah says how much she spent; on the right, the dashboard's "Spending" box updates this month's everyday spending and the daily notes](docs/images/role-money.png)

Illustration: On the left you say how much you spent, and on the right the dashboard's "Spending" box updates this month's everyday spending and the daily notes

▋ What it does
- Logs what you spend in `005 Spending/Spending YYYY-MM.md`, one file per month. Itemized amounts live only here
- Writes a one-line note every day on how today's spending looked, based on your [[Spending Principles]]
- During the Sunday review, it reports the week's totals, with big one-time expenses kept separate from everyday spending
- One sentence logs both food and money: "Had a Sweetgreen salad for lunch, $16." The food goes in your food log, the money goes in your spending log
- Account names, passwords, and card numbers never get written into any file

▋ What you'll see on the dashboard

- "Spending": how much you've spent on everyday stuff this month, how far into your budget you are, and this month's big expenses
- Tap to open it and you'll see how much went to each category and the daily notes from the last few days

▋ What you can say
- "Lunch, $14," "Paid the phone bill, $45," or just send a photo of a receipt
- "How much did I spend this week?"
- "How much have I spent eating out this month?"
- "I want $300 a month to go into a travel fund off the top"

▋ How to get in sync
- Tell it how you want to spend your money and it'll write that into [[Spending Principles]]: "Two sugary drinks a week, max" or "Only take an Uber after 11 PM"
- It won't scold you. It just puts the numbers side by side for you. Whether to change your principles is up to you

▋ What you need to do
- Tell it when you spend money, or send a photo of the receipt
- Decide whether to encrypt your spending log (see "Data security" above)

### Exercise coach

![On the left, Hannah reports her recovery score; on the right, the dashboard's "Workout" box is planned the way she decided](docs/images/role-exercise.png)

Illustration: On the left you report your recovery score, and on the right the dashboard's "Workout" box is planned the way you decided

▋ What it does
- Writes you a training plan that lives in `001 Life Log/Workouts/Training Plan.md`, with a regular version and a lighter version for every day
- Each week, logs what you did and why you skipped anything, in [[Workout Checklist]]
- Looks at your fitness watch: on days your recovery score is low, it suggests the lighter version. It's only a suggestion. You decide
- Plans workouts together with your schedule and your food: workouts never land right before bed, and what to eat before and after is handed off to the diet coach
- How exercise affects your sleep goes in [[How to Sleep Well]]. Exercise itself goes in [[Body Notes]]

▋ What you'll see on the dashboard

- "Workout": what you're doing today, how many sets you've done this week, and what the next set is
- When you finish a set, tap "Done" right on the dashboard

▋ What you can say
- "What's my workout today?"
- "Done! Did an extra set of squats"
- "My recovery is only 35 today"
- "My knee's kind of sore"
- "I want to start running. Can you update my plan?"

▋ How to get in sync
- Tell it what kinds of exercise you like, what time of day you train best, and any old injuries
- On days you follow its suggestion to go lighter, tell it how that felt. It'll remember, and its next suggestion will be more on target

▋ What you need to do
- Tell it when you've worked out. If you have a fitness watch, report your recovery score

### Work PM

> 🚧 Work in progress: the work PM isn't finished. Right now it may feel clunky or weird. You can have the assistant change it however makes sense to you, or just skip it for now. Either is totally fine.

![On the left, Hannah says she finished a ticket; on the right, that ticket's building goes up on the dashboard's "Today's map"](docs/images/role-work.png)

Illustration: On the left you say a ticket is done, and on the right that ticket's building goes up on the dashboard's "Today's map"

▋ What it does
- Manages your tickets: anything that takes several steps, or has something to deliver at the end, gets a ticket. Tickets live in `004 Work/Tickets/`, one file each, and `004 Work/Ticket Board.md` is the overview
- Where tickets live: the assistant asks you the first time you set things up, and you pick one of three (you can switch anytime, just tell it):
	- In your vault: no account, no internet needed. Open Obsidian and they're there
	- In GitHub Issues, with a GitHub Projects board: you can view and drag them around in the GitHub app on your phone too. You need a GitHub account. The assistant sets up the private repo, the board, and the columns for you. You just log in once
	- Your own favorite setup: tell the assistant and it'll design it with you

![The ticket board, kept in the vault](docs/images/tickets-obsidian.png)

Illustration: The ticket board, kept in the vault

![The ticket board, kept in GitHub Projects](docs/images/tickets-github.png)

Illustration: The ticket board, kept in GitHub Projects
- Every ticket has an estimate, the actual hours, and a due date. When you finish one, it asks how long it really took and why it went faster or slower, and writes that up as a one-line retro
- Next time it estimates, it compares against similar finished tickets instead of going on gut feel
- When you start work, it lays out every ticket you have and sorts them into three piles: stale, stuff AI can do for you, and stuff only you can do. Then it lines up today's order
- Plans your work week and puts it into your schedule files
- Pulls rules of thumb out of your finished tickets and writes them into the "Work rules of thumb" section of [[Work Habits]], like "Line art takes 1.75× as long as sketches"

▋ What you'll see on the dashboard

- "Top priority" and "Second priority": the work to move forward today
- "Waiting on": tickets where you're waiting to hear back from someone
- "Today's map": today's tickets drawn as buildings, and each one gets built when you finish it

▋ What you can say
- "Open a ticket: mail the contract to the cafe, has to go out by Friday"
- "Let's get to work"
- "What am I working on today?"
- "#14 is done, took 3.5 hours"
- "Can I fit all my work in this week?"

▋ How to get in sync
- Every time you finish a ticket, be honest about how many hours it really took. It's fine if your estimates are way off at first. Keep logging and they'll get accurate
- When it asks "Why did this take longer than you estimated?", one sentence is enough. That sentence is what your next estimate gets based on

▋ What you need to do
- When you think of something you need to do, have it open a ticket
- When you're done, tell it, along with how long it actually took

### Daily reflection: a mirror for every day

> 🚧 Work in progress: the daily reflection report screen isn't done yet. For now, reflections only get written into the journal file and show up in the dashboard's "Today's log" box. There's no dedicated screen for reading reflection reports yet.

![On the left, Hannah does her daily reflection on her phone; on the right, the dashboard's "Today's log" is filled in](docs/images/role-reflection.png)

Illustration: On the left you do your daily reflection on your phone, and on the right the dashboard's "Today's log" is filled in

▋ What it does
- Looks back on the day with you every day, one question at a time: what you got done, where you got stuck, how this week's focus is going, and how to plan tomorrow
- Then it has the other hats do their part: the scheduler plans tomorrow, the diet coach plans tomorrow's meals, the bookkeeper reports today's spending, and the exercise coach checks tomorrow's workout
- It's a mirror. It lays out what happened based on your records and doesn't draw conclusions for you. When you say something you've realized, it drafts it as a life rule and shows you. It only gets written in once you say yes
- The sleep note you write as the first line of your morning freewriting gets collected separately in [[How to Sleep Well]]
- Ask "Why have I been sleeping badly / putting on weight / so tired lately?" and it lays the good stretch next to the bad few days and goes through them line by line (see Example 1 below)
- Any thought, idea, or finished task you mention during the day gets logged in today's journal file right away

▋ What you'll see on the dashboard

- "Today's log": the thoughts, ideas, and things that happened today
- "Unfinished": what didn't get done today and got moved to tomorrow

▋ What you can say
- "Let's do the daily reflection"
- "Just thought of something: …"
- "Why am I sleeping so badly lately?"

▋ How to get in sync
- Tell it what time of day you're most comfortable reflecting. Hannah, the sample persona, found that reflecting right before bed kept her brain spinning, so she moved it to her train ride home, typing on her phone
- Be honest when you reflect, and talk about where you're really stuck. What it writes down is your own words

▋ What you need to do
- Spend ten to twenty minutes a day answering its questions
- Do a few minutes of freewriting every morning, starting with how you slept (`002 Freewriting/`)

### Sunday review: a mirror for every week

> 🚧 Work in progress: the Sunday review report screen isn't done yet. For now, the review report is just written to a file, and you can see next week's focus in the dashboard's "Next three weeks." There's no dedicated screen for reading review reports yet.

![On the left, Hannah does her review on her phone; on the right, the dashboard's "Next three weeks" has next week planned](docs/images/role-review.png)

Illustration: On the left you do your review on your phone, and on the right the dashboard's "Next three weeks" has next week planned out

▋ What it does
- Goes over what actually happened this week with you: schedule, journal, food, workouts, sleep, spending totals, finished tickets
- Points out tickets that keep getting pushed back and suggests how to get them moving
- Goes through this week's lessons with you one by one: should each one go into one of your rule files or a skill?
- Updates the Road Map, plans next week, and finally writes it all up as a review report in `001 Life Log/Weekly/`

▋ What you'll see on the dashboard

- "Next three weeks": the focus for this week and the two after it
- "This week's calendar": what next week looks like once it's planned

▋ What you can say
- "Let's do the Sunday review"

▋ How to get in sync
- The review changes rules and how next week gets planned. Tell it what you care about most this week and it'll aim at that first

▋ What you need to do
- Set aside an hour or two every Sunday for it and answer its questions one at a time

## Examples

These examples are here so you can see how the vault actually works: which files the assistant writes every day, how those files connect to each other, and how one correction turns into a rule.

In every example, Hannah only does two things: talks to the assistant on her phone, and looks at the dashboard. Which files the assistant changed behind the scenes isn't her problem. Those files only get opened when something goes wrong and needs debugging. If you want to see what the assistant actually wrote, check "Files used in this example" at the bottom of each one. All nine days of Hannah's schedules, food logs, journals, freewriting, spending, and tickets are in the repo, so you can see the traces one event leaves in each of the different files.

All the examples below are about Hannah, the sample persona. Hannah is 32, works in marketing at an e-commerce company in Chicago, takes freelance illustration gigs after work, and goes climbing Tuesday and Thursday nights.

### 1. Why am I sleeping so badly lately?

![On the left, Hannah asks why she's sleeping so badly; on the right, the dashboard's "Second priority" shows the two fixes to test tonight](docs/images/case-sleep.png)

Illustration: On the left she asks why she's sleeping so badly, and on the right the dashboard's "Second priority" shows the two things to test tonight

On the morning of March 9, Hannah wrote in her freewriting that her sleep was "terrible" and her watch said her recovery was only 22. She had a whole list of suspects: The cold medicine? The boba? Climbing too late? Chatting with the assistant too late? Work stress?

She asked the assistant: "Why am I sleeping so badly lately? I slept great in February."

The assistant started with [[How to Sleep Well]] and found her best stretch: the nights of February 14 to 23, when nine out of ten nights were good. Then it lined up those ten days against her schedule files, food logs, journals, spending, and watch numbers from the last few days, and checked her five suspects one at a time:

- Climbing too late: the evidence backs it up. In February she always started climbing at 7 PM, and all those nights were good. On 3/2 she climbed until 9 PM and on 3/8 until 10:30 PM, and both nights were bad. On 3/4 she climbed at 7 like usual, and slept really well
- The boba: the evidence backs it up, but it always came along with something else. Of the four nights she had a sugary drink after 3 PM, three were bad and one was so-so
- The cold medicine: not enough evidence. She'd only taken it one night, and four other things happened that same night. But the label says it "may cause sleeplessness or a racing heart," and she woke up around 4 AM with her heart pounding, so the assistant suggested asking a pharmacist about the evening dose
- Chatting with the assistant too late: only one night, so not enough evidence. But the three nights she pushed her daily reflection to right before bed, she slept so-so or badly
- Work stress: the records don't line up with it. On 3/4 she was just as busy, but she left work on time and climbed at 7 PM, and she slept really well

Then it added things she hadn't listed but that showed up in the records: what time she ate her last bite (always before 9 PM in February, but 9:40, 10:30, and 10:50 PM on the three recent bad nights), whether her phone came into the bedroom, the two beers at the team dinner on 3/5, and still drawing line art right before bed on 3/3.

In the end the assistant made just one suggestion: tonight, test the two things she always did in February and kept breaking this week. Phone stays in the living room, last bite before 9 PM, and tomorrow morning will tell. Whether to do it was Hannah's call. She said OK, and the assistant wrote the test into the "Next experiment" box in [[How to Sleep Well]].

Full conversation: [docs/examples/01 Why am I sleeping so badly lately.md](docs/examples/01%20Why%20am%20I%20sleeping%20so%20badly%20lately.md)

### 2. Fix it once and it stays fixed

![On the left, Hannah says the post office was closed; on the right, the dashboard's "Today's schedule" has already been fixed](docs/images/case-post.png)

Illustration: On the left she says the post office was closed, and on the right the dashboard's "Today's schedule" has already been fixed

On March 3, the assistant scheduled "Mail the contract to the cafe" for Hannah at 5 PM. She got to the post office right at 5, just as it closed.

Hannah told the assistant what happened. Instead of just apologizing, the assistant added two lines to the life rules in [[About Me]]:

- For anything with business hours, check every open window that day and schedule it in the earliest one that fits along the way
- When something earlier in the day changes, recheck every later item with business hours to see if it can move earlier

The next day, the assistant scheduled the contract for her lunch break, and she mailed it from the post office near work. Every time the assistant plans a schedule now, it checks this rule as part of the "scheduling checklist."

The full story: [docs/examples/02 Fix it once and it stays fixed.md](docs/examples/02%20Fix%20it%20once%20and%20it%20stays%20fixed.md)

### 3. I said two hours. It took three and a half

![On the left, Hannah says she finished a ticket; on the right, that ticket's building goes up on the dashboard's "Today's map"](docs/images/role-work.png)

Illustration: On the left she says a ticket is done, and on the right that ticket's building goes up on the dashboard's "Today's map"

Hannah took on a menu illustration job for a cafe, split into three tickets: sketches, line art, and color. She estimated 2 hours for the line art. It actually took 3.5.

When she finished, the assistant asked: "This one took 1.5 hours longer. What took longer than you expected?" She said there was way more detail than in the sketches. The assistant wrote that up as the ticket's retro, and in the "Work rules of thumb" section of [[Work Habits]], it added "Line art takes 1.75× as long as sketches."

For the next ticket, color, the assistant based its estimate on the two finished tickets instead of gut feel.

The full story: [docs/examples/03 I said two hours. It took three and a half.md](docs/examples/03%20I%20said%20two%20hours.%20It%20took%20three%20and%20a%20half.md)

### 4. Starving after the gym, then wide awake

![On the left, Hannah does her daily reflection on her phone; on the right, the dashboard's "Today's log" is filled in](docs/images/role-reflection.png)

Illustration: On the left she does her daily reflection on her phone, and on the right the dashboard's "Today's log" is filled in

On March 2, Hannah had to work late, so climbing got pushed to 7:30 PM. She went home hungry afterward, didn't eat dinner until 9:40, and tossed and turned all night.

During the daily reflection, the assistant just laid out the timeline for that day and didn't draw any conclusions. Hannah spotted it herself: "I think I went too long without eating, and then after dinner I was totally wired." The assistant turned that into a draft life rule, she said OK, and it went in: eat half your dinner before climbing, have a Fairlife protein shake after, and finish your last bite before 9 PM.

From then on, the diet coach planning dinner and the scheduler planning climbing both read that rule. One realization changed how two hats work.

The full story: [docs/examples/04 Starving after the gym, then wide awake.md](docs/examples/04%20Starving%20after%20the%20gym,%20then%20wide%20awake.md)

### 5. Cook with what's in the fridge

![On the left, Hannah sends a photo of her fridge; on the right, the dashboard's "Shopping list" has what's missing](docs/images/case-fridge.png)

Illustration: On the left she sends a photo of her fridge, and on the right the dashboard's "Shopping list" has what's missing

Late in the afternoon on March 3, Hannah sent the assistant a photo of her fridge. The assistant logged everything in it to [[Fridge and Shopping List]] and noticed that two chicken breasts and half a head of cabbage wouldn't last much longer. So it pushed back the air fryer salmon she'd been planning (it's frozen, so it'll keep) and swapped in Instant Pot chicken and cabbage, which uses exactly those two things. It made two servings at once, with the second one saved for dinner after climbing the next day.

The assistant also told her why it would taste good: the chicken juices drip down into the cabbage underneath, and the savory-sweet oyster sauce plays off the cabbage's natural sweetness. She was out of eggs, protein shakes, and greens, so the assistant put together her Trader Joe's list and timed it so she could start the Instant Pot, go shopping, and get home just as dinner was ready.

The full story: [docs/examples/05 Cook with what's in the fridge.md](docs/examples/05%20Cook%20with%20what's%20in%20the%20fridge.md)

### 6. Nine sugary drinks in one week

![On the left, Hannah does her review on her phone; on the right, the dashboard's "Next three weeks" has next week planned](docs/images/role-review.png)

Illustration: On the left she does her review on her phone, and on the right the dashboard's "Next three weeks" has next week planned out

During the Sunday review, the assistant reported the week's spending totals and pointed something out along the way: nine sugary drinks, almost $60, and three of them after 3 PM. Hannah's spending principles say two a week, max.

The assistant didn't lecture her. It just put three facts side by side: nine drinks, almost $60, three after 3 PM (and she slept badly on two of those three nights). Hannah decided to add "No caffeine after 3 PM" to her life rules.

The full story: [docs/examples/06 Nine sugary drinks in one week.md](docs/examples/06%20Nine%20sugary%20drinks%20in%20one%20week.md)

## Getting started

This vault is meant to be opened in Obsidian. At your computer, you talk to the assistant through Claudian inside Obsidian. When you're out, you talk to it through the Claude app on your phone (Remote Control). Either way, you're looking at the Life Dashboard. The Obsidian plugins you need are already in the vault and get set up as soon as you open it:

- Claudian: the chat window for talking to the assistant inside Obsidian (it runs Claude Code behind the scenes)
- Dataview: makes the Life Dashboard work
- BRAT: every time you open Obsidian, it updates Claudian to the latest version

Go through these steps in order once. It takes about 15 minutes.

▋ Step 1: Install Claude Code

![Paste one command into Terminal, then type claude to log in](docs/images/install-terminal.png)

Illustration: Paste one command into Terminal, then type claude to log in

1. Open Terminal on your Mac (it's in Applications → Utilities)
2. Paste this line and press Return:

	```
	curl -fsSL https://claude.ai/install.sh | bash
	```

3. When it's finished, quit Terminal and open a new window. Type `claude`, press Return, and follow the prompts to log in to your Claude account (you'll need a paid plan)
4. Once you see the Claude Code screen, you're set. Close Terminal. From here on you'll use it inside Obsidian, so you won't need Terminal again

▋ Step 2: Install Obsidian

![Download it from obsidian.md](docs/images/install-obsidian-download.png)

Illustration: Download it from obsidian.md

Download and install it from [obsidian.md](https://obsidian.md).

▋ Step 3: Download this vault

![Click the green Code button, then Download ZIP](docs/images/install-download-zip.png)

Illustration: Click the green Code button, then Download ZIP

1. At the top of this page, click the green "Code" button → "Download ZIP"
2. Unzip it, rename the folder to "life-zen-en", and move it into your Documents folder

(If you use git, you can also run `git clone https://github.com/chiukaun/life-zen-en.git life-zen-en`.)

▋ Step 4: Open it in Obsidian

![Choose "Open folder as vault," then pick the life-zen-en folder](docs/images/install-open-vault.png)

Illustration: Choose "Open folder as vault," then pick the "life-zen-en" folder

1. Open Obsidian, choose "Open folder as vault," and pick the "life-zen-en" folder from the last step
2. Obsidian will ask whether you trust the author of this vault. Choose "Trust author and enable plugins"

	![Choose "Trust author and enable plugins"](docs/images/install-trust.png)

	Illustration: Choose "Trust author and enable plugins"
	If you didn't see that question and the plugins aren't showing up: go to Settings → Community plugins → click "Turn on community plugins"
3. The plugins all turn on automatically. You don't need to install anything else

▋ Step 5: Say hi to the assistant in Claudian

![Hannah says "hi" to the assistant in Claudian on the right; it explains this is Kaun's system and that it'll adapt to you, then starts the six setup questions](docs/images/install-claudian.png)

Screenshot: Say "hi" to the assistant in Claudian on the right. It first explains that this is Kaun's system and that it'll adapt to you, then starts asking you six questions

1. Click the Claudian icon in the ribbon on the left to open the chat window (or press Cmd+P and type "Claudian")
	If Claudian says it can't find Claude Code: open Claudian's settings and set the Claude Code path to `~/.local/bin/claude`
2. In Claudian, say "hi" to the assistant
3. It'll notice the vault still has the sample persona in it and ask if you want to start setting things up. Then it gets to know you in six questions: the basics, your body and goals, your tastes, your workouts and daily routine, money and work, and where your tickets should live
4. Once it's done asking, it moves the sample files into `999 Sample Archive/` and swaps in your own
5. From then on, just talk to it in Claudian every day: "Plan tomorrow for me," "Had a Chipotle burrito bowl for lunch, $14," "Done with my workout," "Finished this ticket, took 3 hours," "Let's do the daily reflection."

The vault is already set up so the assistant has full permissions. It can read files, edit files, and run commands without asking you every time, and it can even change its own playbook (the skills, CLAUDE.md, and other system rules). That's what lets it reshape itself to fit you as you use it. It still sticks to "two-way doors, just do it; one-way doors, ask first": spending money, sending anything out, deleting things that can't be recovered, and uploading data to the cloud always get your OK first. Claudian uses Claude's Opus model by default. If you want to stretch your usage further, you can switch to Sonnet in Claudian's settings.

▋ Step 6: Open the Life Dashboard

![What the Life Dashboard actually looks like when you open it in Obsidian](docs/images/install-dashboard-real.png)

Screenshot: The Life Dashboard opened in Obsidian (fresh download with no data of your own yet, so it shows a day from the sample persona)

In the file list on the left side of Obsidian, click `Life Dashboard.md` and switch to Reading view (the book icon in the top right). Until you have data of your own, it shows the most recent day from the sample persona.

▋ Step 7: Talk to the assistant from your phone too

When you're out, use the Claude app on your phone to connect to the assistant on your computer at home:

1. On the computer that stays on 24/7, open Terminal and paste these two lines (the first one goes into your life-zen-en folder, so change the path if you put it somewhere else):

	```
	cd ~/Documents/life-zen-en
	claude --remote-control --permission-mode bypassPermissions
	```

	![On the left, Hannah texts the assistant from her phone; on the right, the dashboard updates to match](docs/images/install-remote.png)

2. A QR code will show up in Terminal. Scan it with your phone, or open the Claude app on your phone → "Code" → pick this session from the list
3. From now on, anything you type on your phone goes to the assistant on your computer at home. Files it changes show up right away on your computer and on the dashboard
4. Don't close the Terminal window, and don't let the computer sleep (System Settings → Energy, turn on "Prevent automatic sleeping when the display is off"). If the computer restarts, run step 1 again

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

This project is still in development. There are two ways to help:

▋ Report a problem: open an issue

Issues are this repo's message board. If something feels off, the assistant got something wrong, or the instructions don't make sense, go to [Issues](https://github.com/chiukaun/life-zen-en/issues), click "New issue," and write down what happened and what you expected it to do. You don't need to know how to code.

▋ Fix it yourself: send a pull request

A pull request (PR for short) means "I made a version with a fix. Want to take a look and pull it in?" Here's how it works:

1. Click "Fork" in the top right of this repo to make a copy under your own GitHub account
2. Make your changes in your copy (editing skills, editing the docs, fixing bugs, anything goes)
3. When you're done, GitHub will show a "Contribute → Open pull request" button. Click it and write a quick note about what you changed and why
4. If I look it over and like it, I'll merge your changes in, and everyone who downloads it after that gets your improvements

Not comfortable with GitHub? No problem. Just tell your assistant "I want to send this change to Life Zen as a pull request," and it'll walk you through it step by step.

## License

MIT. Use it, change it, have at it.
