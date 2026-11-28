# Assignment 2 – Git Scenario-Based Assessment

Solutions and explanations for all **20 scenario-based Git exercises** from [Assignment_2_ Git_Scenario_Based_Assessment.docx](../Docs/Assignment_2_%20Git_Scenario_Based_Assessment.docx).

- **Target Environment**: Git 2.28+, Bash-style CLI
- **Defaults**: `main` as the default branch, `origin` as the remote (unless noted otherwise)

---

## Contents

| Part | Topic | Questions | File |
|---|---|---|---|
| **Part 1** | **Git Fundamentals**: `init`, `clone`, `add`, `commit`, `push`, `pull`, `.gitignore`, untracking secrets, SSH setup, `commit --amend` | Q1 – Q10 | [Part_1_Git_Fundamentals.md](./Part_1_Git_Fundamentals.md) |
| **Part 2** | **Branching and Merging**: `switch`, branch rename/delete, `--ff-only`, `--no-ff`, conflict resolution, `merge --abort`, `rebase`, shared-branch workflow, release workflow | Q11 – Q20 | [Part_2_Branching_Merging.md](./Part_2_Branching_Merging.md) |

---

## Question Index

| Q | Title | Level | Concepts |
|---|---|---|---|
| Q1 | Starting Version Control for a Billing Project | Easy | `git init -b main`, `git status` |
| Q2 | Configuring Identity and Making the First Commit | Easy | `git config --global`, `git add`, `git commit` |
| Q3 | Committing Only the Finished Work | Easy | Selective staging, `git status` |
| Q4 | Joining a Team by Cloning the Repository | Easy | `git clone <url> <dir>`, `git log --oneline` |
| Q5 | Publishing a Local Project to GitHub | Medium | `git remote add`, `git push -u`, `git remote -v` |
| Q6 | Push Rejected: Syncing with Teammates | Medium | `git fetch`, commit inspection, `git merge`, `git push` |
| Q7 | Keeping Passwords and Build Files Out of Git | Medium | `.gitignore` rules & negation (`!audit.log`) |
| Q8 | A Password Was Already Committed | Medium | `git rm --cached`, `.gitignore` behavior, secret rotation |
| Q9 | Moving from HTTPS to SSH | Hard | `ssh-keygen`, `ssh-agent`, `ssh-add`, `ssh -T`, `git remote set-url` |
| Q10 | Fixing the Last Commit Before Pushing | Hard | `git commit --amend`, rewriting shared history |
| Q11 | Building a Feature Without Touching `main` | Easy | `git switch -c`, `git branch --show-current`, `git branch` |
| Q12 | Renaming and Cleaning Up Branches | Easy | `git branch -m`, `git branch -d`, `git push origin --delete` |
| Q13 | Merging a Finished Feature in a Straight Line | Medium | `git merge --ff-only`, `git log --oneline --graph` |
| Q14 | Merging Parallel Work with a Merge Commit | Medium | `git merge --no-ff -m`, `git log --oneline --graph` |
| Q15 | Resolving a Merge Conflict in the Website Title | Medium | Conflict detection, editing markers, `git add`, `git commit` |
| Q16 | Cancelling a Risky Merge | Medium | Listing conflicted files, `git merge --abort`, `git status` |
| Q17 | Rebasing a Feature onto the Latest `main` | Hard | `git rebase main`, `git merge --ff-only` |
| Q18 | Conflict in the Middle of a Rebase | Hard | Resolving rebase conflicts, `git rebase --continue`, `git rebase --abort` |
| Q19 | Merge or Rebase on a Shared Branch? | Hard | Shared branch policy (merge vs rebase), `git fetch`, `git merge`, `git push` |
| Q20 | Release Week: Feature Branch to Production | Hard | End-to-end feature branch, conflict resolution, `--no-ff` merge, cleanup |
