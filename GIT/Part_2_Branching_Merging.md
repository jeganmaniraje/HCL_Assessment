# Part 2 – Branching and Merging (Q11 – Q20)

> **Assumptions**: Git 2.28+, bash-style terminal, `main` as the default branch, and `origin` as the remote (unless stated otherwise).

---

### Question 11 – Building a Feature Without Touching `main`
**Level:** Easy

**Commands:**
```bash
git switch -c feature/search
git branch --show-current
git branch
```

**Result:** Creates `feature/search` and switches to it in one step, prints `feature/search` as the current branch, and lists both `main` and `feature/search` with `feature/search` marked active (`*`).

---

### Question 12 – Renaming and Cleaning Up Branches
**Level:** Easy

**Commands:**
```bash
git branch -m featur/login feature/login
git branch -d feature/signup
git push origin --delete feature/signup
```

**Result:** Renames the misspelled branch `featur/login` to `feature/login`, safely deletes the merged local `feature/signup` branch, and removes `feature/signup` from `origin`.

---

### Question 13 – Merging a Finished Feature in a Straight Line
**Level:** Medium

**Commands:**
```bash
git switch main
git merge --ff-only feature/search
git log --oneline --graph
```

**Result:** Switches to `main`, fast-forwards `main` to `C4` (refusing the merge if a fast-forward is not possible), and displays a linear graph: `C1 -> C2 -> C3 -> C4`.

---

### Question 14 – Merging Parallel Work with a Merge Commit
**Level:** Medium

**Commands:**
```bash
git switch main
git merge --no-ff -m "Merge feature/reports into main" feature/reports
git log --oneline --graph
```

**Result:** Switches to `main`, creates an explicit two-parent merge commit with the specified message even if a fast-forward were possible, and displays the branching and joining lines in the graph.

---

### Question 15 – Resolving a Merge Conflict in the Website Title
**Level:** Medium

**Commands to start the merge and list conflicted files:**
```bash
git merge feature/footer
git diff --name-only --diff-filter=U
```

**Final content of the conflicting line in `index.html`:**
```html
<title>TechSoft Student Portal</title>
```

**Commands to mark resolved and complete the merge:**
```bash
git add index.html
git commit --no-edit
```

*(Using `git commit` without `--no-edit` also works if you want to review or customize the default merge commit message in your editor.)*

---

### Question 16 – Cancelling a Risky Merge
**Level:** Medium

**Commands:**
```bash
git diff --name-only --diff-filter=U
git merge --abort
git status
```

**Result:** Lists only the unmerged/conflicted files (`cart.c`, `orders.c`, `payment.c`), aborts the in-progress merge to restore `main` to its pre-merge commit, and confirms a clean working tree.

---

### Question 17 – Rebasing a Feature onto the Latest `main`
**Level:** Hard

**Commands:**
```bash
git switch feature/profile
git rebase main
git log --oneline
git switch main
git merge --ff-only feature/profile
```

**Result:** Replays `P1` and `P2` on top of `C4` on `feature/profile`, verifies the linear order (`C1, C2, C3, C4, P1', P2'`), and fast-forwards `main` so the final history on `main` is a single straight line.

---

### Question 18 – Conflict in the Middle of a Rebase
**Level:** Hard

**Final content of the conflicting line in `pricing.c`:**
```c
#define DISCOUNT_RATE 15
```

**Commands to mark resolved and continue the rebase:**
```bash
git add pricing.c
git rebase --continue
```

**Command to cancel the rebase instead:**
```bash
git rebase --abort
```

---

### Question 19 – Merge or Rebase on a Shared Branch?
**Level:** Hard

**Decision and Justification:**
Use **merge** rather than rebase in this situation. Because `feature/api` has already been pushed and Arun and Kavya are actively committing to it, rebasing and force-pushing would rewrite shared commit IDs and leave teammates with diverged histories and duplicate commits when they pull. Merging `origin/main` into `feature/api` integrates the latest changes from `main` safely without altering any commits teammates already have.

**Commands:**
```bash
git fetch origin
git merge origin/main
git push origin feature/api
```

---

### Question 20 – Release Week: Feature Branch to Production
**Level:** Hard

**Commands (in order):**
```bash
# 1. Create and switch to feature/invoice, then commit invoice.c
git switch -c feature/invoice
git add invoice.c
git commit -m "Add invoice generation"

# 2. Fetch latest changes and merge origin/main into feature/invoice
git fetch origin
git merge origin/main

# 3. After resolving the conflict in invoice.c (keeping both changes and removing conflict markers),
#    stage the file and complete the merge
git add invoice.c
git commit --no-edit

# 4. Push feature/invoice to origin
git push -u origin feature/invoice

# 5. Switch to main, sync with origin/main, merge feature/invoice with a merge commit, and push main
git switch main
git merge --ff-only origin/main
git merge --no-ff -m "Merge feature/invoice into main" feature/invoice
git push origin main

# 6. Delete feature/invoice locally and on origin
git branch -d feature/invoice
git push origin --delete feature/invoice
```
