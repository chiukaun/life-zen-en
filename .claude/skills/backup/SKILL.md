---
name: backup
description: Backs up the user's vault to their own private GitHub repo. Creates the private repo, has them choose whether the spending log is encrypted or left out of the backup, and installs an hourly auto-backup. Off by default; only runs when the user asks. Use when the user says "set up backups", "back up to GitHub", "is my stuff backed up", "turn off backups", or asks how to back up the vault.
---

# Backup (backup)

## What this skill does

By default, the vault lives only on the user's computer and never uploads anything on its own. If the computer dies or gets stolen, the data's gone.

If they want a backup, this skill pushes the vault to their own private GitHub repo (GitHub is a cloud service for storing code, and only they can see a private repo), then installs a scheduled job that backs up every hour.

⛔ Off by default. Only do this when the user asks. Uploading to the cloud is their call.

## Before you start, explain three things

Say all three at once, then ask if they want to go ahead:

1. Your data will sit on GitHub's servers. GitHub encrypts it in transit and at rest, but it holds the keys, so you're not the only one who can unlock it
2. Pick one for the spending log:
	- Encrypt it before uploading (git-crypt): on GitHub the spending files are gibberish, and only your computer can unlock them. You'll get a key file to keep somewhere safe, separate from your vault. Lose it and the spending data in the backup is gone for good
	- Don't upload it: the spending log stays on your computer and isn't in the backup
3. You'll need a GitHub account (a free one is fine)

## Steps

1. Check the tools: `command -v git gh`. If `gh` is missing, ask the user to install it (macOS: `brew install gh`). If `gh auth status` shows they're not logged in, ask them to run `gh auth login` and follow the prompts. Only the user can do these two steps. You do everything else
2. If they chose "encrypt" for the spending log:
	- Make sure git-crypt is installed: `command -v git-crypt`. If it's not, ask them to install it (`brew install git-crypt`)
	- `git-crypt init`
	- Add this line to `.gitattributes`: `005[[:space:]]Spending/** filter=git-crypt diff=git-crypt`
	- Export the key: `git-crypt export-key ~/Desktop/life-zen-spending.key`. Have the user put that file in their password manager or on a USB drive, then delete it from the Desktop. ⚠️ The key never goes in the vault and never gets uploaded
	- If they chose "don't upload" for the spending log: in `.gitignore`, remove the `#` in front of the `# 005 Spending/` line
3. Switch to the user's own repo:
	- First check `git rev-parse --is-inside-work-tree`. If they downloaded the ZIP, it isn't a git repo yet: run `git init -b main`, `git add -A`, and `git commit -m "First backup"` (set up `.gitattributes` and `.gitignore` before `git add`)
	- If they cloned it, `origin` points at the template. Rename it and keep it for pulling updates later: `git remote rename origin template`
	- Create the private repo and push: `gh repo create <name the user picks> --private --source . --push`
	- ⛔ Always `--private`
4. Verify:
	- `gh repo view --json visibility` must say `PRIVATE`
	- If they chose encryption: pick a spending file and run `git show "HEAD:005 Spending/Spending YYYY-MM.md" | head -c 10`. The output has to start with `GITCRYPT`. If it doesn't, stop, tell the user, and don't push anything else
	- If they chose not to upload: `git ls-files "005 Spending"` must come back empty
5. Install the hourly auto-backup (macOS):
	- Copy `scripts/backup.plist` to `~/Library/LaunchAgents/com.life-zen.backup.plist`, and replace `__REPO__` inside it with the full path to this repo
	- `launchctl load ~/Library/LaunchAgents/com.life-zen.backup.plist`
	- Tell the user: from now on, any changed files get backed up automatically at the top of every hour, as long as the computer is on
6. Report back: the repo URL, which spending-log option they picked, whether the key is stored safely, and whether the auto-backup is installed

## If the user wants to turn off backups

- `launchctl unload ~/Library/LaunchAgents/com.life-zen.backup.plist` stops the auto-backup
- Deleting the copy in the cloud is their call (a deleted GitHub repo can't be recovered). If they want it gone, have the steps ready and let them click the button themselves

## If the user asks "Is my stuff backed up?"

- Check that `git remote -v` shows their own repo, run `git log -1` for when the last backup happened, and run `launchctl list | grep life-zen.backup` to see if the scheduled job is still there. Report exactly what you find
