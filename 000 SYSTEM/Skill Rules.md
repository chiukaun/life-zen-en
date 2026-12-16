These are the rules for editing skills. Follow them when the assistant edits a skill on its own, or when you want to change how the assistant does something.

---

## Where skills live

- Each skill lives at `.claude/skills/<name>/SKILL.md`
- There are nine: itinerary (scheduling), diet-coach (diet coach), bookkeeper (spending log), exercise-coach (exercise coach), work-pm (work PM), get-to-know (get-to-know questions), backup (backups), daily-reflection (daily reflection), weekly-review (Sunday review)

## Permissions

The assistant has full permission to edit the skills, CLAUDE.md, the rule files in `000 SYSTEM/`, and the dashboard without asking the user first. After a change, it says in its reply what it changed.

## When to edit a skill

- The user teaches the assistant a new way of doing something, or corrects it, and the new way should be followed every time from now on: edit that skill
- Facts that are only about this person (where they live, when they go to bed, what they don't eat): don't edit a skill. Put them in [[About Me]] or the matching life note
- Improvements the assistant picks up from its own work: put them in [[Assistant Principles]]

If you can't tell where something belongs: put it in [[Assistant Principles]] for now, and decide with the user during the Sunday review whether to move it into a skill.

## How to edit

1. Read before you edit: read the whole skill first and make sure the new rule doesn't conflict with an old one. If it does, change the old rule. Never leave two rules that contradict each other
2. Put it in the right section. Don't just keep piling things onto the bottom
3. When you're done, say in your reply which skill you changed, which section, and what it says now
4. If you're using git, use that same sentence as the commit message so the change is easy to find and roll back later

## Rules for every skill

No need to repeat these in each skill:

1. Read before you edit: before updating any file, read its current content and format, then make the change
2. Keep the tone natural and plain, like a friend texting
3. After writing, list the files you changed so the user can click through to them
4. Use plain, standard punctuation. No bold text
