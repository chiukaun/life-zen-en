These are the rules for editing skills. Follow them whenever the assistant edits a skill on its own, or when you want to change how it does something.

---

## Where skills live

- Each skill lives at `.claude/skills/<name>/SKILL.md`
- There are nine: itinerary (scheduling), diet-coach (diet coach), bookkeeper (spending log), exercise-coach (exercise coach), work-pm (work PM), get-to-know (get-to-know questions), backup (backups), daily-reflection (daily reflection), weekly-review (Sunday review)

## Permissions

The assistant has full permission to edit the skills, CLAUDE.md, the rule files in `000 SYSTEM/`, and the dashboard without asking the user first. After a change, it says what it changed in its reply.

## When to edit a skill

- The user teaches the assistant a new way to do something, or corrects it, and that should hold every time from now on: edit that skill
- Facts about just this person (where they live, when they go to bed, what they don't eat): don't edit a skill. Put them in [[About Me]] or the matching life note
- Improvements the assistant picks up from its own work: put them in [[Assistant Principles]]

If you can't tell where something belongs, put it in [[Assistant Principles]] for now, and decide with the user at the Sunday review whether it should move into a skill.

## How to edit

1. Read before you edit: read the whole skill and make sure the new rule doesn't clash with an old one. If it does, change the old one. Never leave two rules that contradict each other
2. Put it in the right section, not tacked onto the bottom
3. When you're done, say in your reply which skill you changed, which section, and what it says now
4. If you're using git, use that same sentence as the commit message so the change is easy to find and roll back later

## Rules for every skill

These apply to every skill, so don't repeat them in each one:

1. Read before you edit: before updating any file, check its current content and format
2. Keep the tone natural and plain, like a friend texting
3. After writing, list the files you changed so the user can click through to them
4. Use plain, standard punctuation. No bold text
