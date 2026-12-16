---
name: backup
description: Backs up the user's vault to their own private GitHub repo. Creates the private repo, decides whether the spending log gets encrypted or stays off the backup, and installs an hourly auto-backup. Off by default; only runs when the user asks. Use when the user says "set up backups", "back up to GitHub", "is my stuff backed up", "turn off backups", or asks how to back up the vault.
---

# Backup (backup)

## What this skill does

By default, the vault only lives on the user's computer and never uploads anywhere on its own. If the computer dies or gets stolen, the data is gone.

If the user wants a backup, this skill pushes the vault to their own private GitHub repo (GitHub is a cloud service for storing code; a private repo is visible only to them), then installs a scheduled job that backs up once an hour.

⛔ Off by default. Only do this when the user asks for a backup. Uploading to the cloud is their decision, not the assistant's.

## Before you start, explain three things

Say all three at once, then ask if they want to go ahead:

1. The data will live on GitHub's servers. GitHub encrypts it at rest and in transit, but GitHub holds the keys, so you're not the only one who can unlock it
2. Pick one option for the spending log:
	- Encrypt it before uploading (git-crypt): the spending files show up as gibberish on GitHub, and only your computer can unlock them. You'll need to keep a separate key file safe. Lose the key and the spending data in the backup can't be recovered
	- Don't upload it: the spending log stays on your computer only, and the backup won't include it
3. You'll need a GitHub account (a free one is fine)

## Steps

1. Check the tools: `command -v git gh`. If `gh` is missing, ask the user to install it (macOS: `brew install gh`). If `gh auth status` shows they're not logged in, ask them to run `gh auth login` and follow the prompts. Only the user can do these two steps; the assistant does everything else
2. If they chose "encrypt" for the spending log:
	- Make sure git-crypt is installed: `command -v git-crypt`. If it's not, ask them to install it (`brew install git-crypt`)
	- `git-crypt init`
	- Add this line to `.gitattributes`: `005[[:space:]]Spending/** filter=git-crypt diff=git-crypt`
	- Export the key: `git-crypt export-key ~/Desktop/life-zen-spending.key`. Ask the user to put that file in their password manager or on a USB drive, then delete it from the Desktop. ⚠️ This key must never go in the vault or get uploaded
	- If they chose "don't upload" for the spending log: in `.gitignore`, remove the `#` in front of the `# 005 Spending/` line
3. Switch to the user's own repo:
	- First check `git rev-parse --is-inside-work-tree`. If the user downloaded the ZIP, this isn't a git repo yet. Run `git init -b main`, `git add -A`, and `git commit -m "First backup"` (`.gitattributes` and `.gitignore` have to be set up before `git add`)
	- If they cloned it: the existing `origin` points at the template. Rename it and keep it for pulling updates later: `git remote rename origin template`
	- Create the private repo and push: `gh repo create <name the user picks> --private --source . --push`
	- ⛔ Always `--private`
4. Verify:
	- `gh repo view --json visibility` must say `PRIVATE`
	- If they chose encryption: pick a spending file and run `git show "HEAD:005 Spending/Spending YYYY-MM.md" | head -c 10`. It has to start with `GITCRYPT`. If it doesn't, stop, tell the user, and don't push anything else
	- If they chose not to upload: `git ls-files "005 Spending"` must come back empty
5. Install the hourly auto-backup (macOS):
	- Copy `scripts/backup.plist` to `~/Library/LaunchAgents/com.life-zen.backup.plist`, and replace `__REPO__` inside it with the full path to this repo
	- `launchctl load ~/Library/LaunchAgents/com.life-zen.backup.plist`
	- Tell the user: from now on, at the top of every hour, any changed files get backed up automatically. It only runs while the computer is on
6. Report back: the repo URL, which spending-log option they chose, whether the key is stored safely, whether the auto-backup is installed

## If the user wants to turn off backups

- `launchctl unload ~/Library/LaunchAgents/com.life-zen.backup.plist` stops the auto-backup
- Whether to delete the copy in the cloud is their call (a deleted GitHub repo can't be recovered). If they want it gone, have the steps ready and let them click the button themselves

## If the user asks "Is my stuff backed up?"

- Check whether `git remote -v` shows their own repo, when the last backup was with `git log -1`, and whether the scheduled job is still there with `launchctl list | grep life-zen.backup`. Report exactly what you find
