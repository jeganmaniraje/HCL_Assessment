# Part 1 – Git Fundamentals (Q1 – Q10)

> **Assumptions**: Git 2.28+, bash-style terminal, `main` as the default branch, and `origin` as the remote (unless stated otherwise).

---

### Question 1 – Starting Version Control for a Billing Project
**Level:** Easy

**Commands:**
```bash
git init -b main
git status
```

**Result:** Initializes a new repository inside `billing-app` with `main` as the initial branch and lists `billing.c`, `utils.c`, and `README.md` as untracked files.

---

### Question 2 – Configuring Identity and Making the First Commit
**Level:** Easy

**Commands:**
```bash
git config --global user.name "Arjun Kumar"
git config --global user.email "arjun@example.com"
git add index.html style.css
git commit -m "Add initial landing page"
```

**Result:** Sets Arjun's global Git identity across all repositories on the machine, stages both files, and creates the initial commit authored by `Arjun Kumar`.

---

### Question 3 – Committing Only the Finished Work
**Level:** Easy

**Commands:**
```bash
git add attendance.py report.py
git commit -m "Add attendance report"
git status
```

**Result:** Only `attendance.py` and `report.py` are committed; `notes.txt` remains modified and unstaged in the working directory.

---

### Question 4 – Joining a Team by Cloning the Repository
**Level:** Easy

**Commands:**
```bash
git clone https://github.com/techsoft/inventory-system.git inventory
cd inventory
git log --oneline
```

**Result:** Clones the remote repository into a local `inventory` directory, enters it, and displays the commit history with one line per commit.

---

### Question 5 – Publishing a Local Project to GitHub
**Level:** Medium

**Commands:**
```bash
git remote add origin git@github.com:karthik/library-app.git
git push -u origin main
git remote -v
```

**Result:** Links the local repository to `origin`, pushes the three local commits on `main` while setting `origin/main` as upstream, and verifies both fetch and push remote URLs.

---

### Question 6 – Push Rejected: Syncing with Teammates
**Level:** Medium

**Commands:**
```bash
git fetch origin
git log --oneline main..origin/main
git merge origin/main
git push origin main
```

**Result:** Downloads remote updates without merging, inspects the commits present on `origin/main` that are missing from local `main`, merges them into `main`, and pushes the combined history to `origin`.

---

### Question 7 – Keeping Passwords and Build Files Out of Git
**Level:** Medium

**`.gitignore` content:**
```gitignore
config.env
build/
*.log
!audit.log
```

**Commands:**
```bash
git status
git add main.c utils.c audit.log .gitignore
git commit -m "Add source files and gitignore"
```

**Result:** `config.env`, `build/`, `debug.log`, and `error.log` are ignored by Git, while `audit.log` is explicitly excepted and committed alongside `main.c`, `utils.c`, and `.gitignore`.

---

### Question 8 – A Password Was Already Committed
**Level:** Medium

**Commands:**
```bash
git rm --cached config.env
git commit -m "Stop tracking config.env"
git push origin main
```

**Why `.gitignore` alone did not stop Git from tracking `config.env`:**
Adding a file to `.gitignore` only instructs Git to ignore untracked files and has no effect on files that are already recorded in Git's index. Because `config.env` was committed before being added to `.gitignore`, Git keeps tracking modifications to it until it is explicitly removed from the index with `git rm --cached`.

**Recommended action for the exposed password:**
Rahul should immediately rotate (revoke and replace) the database password, because the old secret remains accessible in the pushed Git commit history even after `config.env` is untracked.

---

### Question 9 – Moving from HTTPS to SSH
**Level:** Hard

**Commands (Linux/macOS):**
```bash
ssh-keygen -t ed25519 -C "rahul@example.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com
git remote set-url origin git@github.com:rahul/payroll.git
git remote -v
```

*(Paste the output of `cat ~/.ssh/id_ed25519.pub` into GitHub SSH key settings before running `ssh -T git@github.com`.)*

**Result:** Generates an `ed25519` SSH key pair, loads the private key into `ssh-agent`, displays the public key, verifies GitHub SSH authentication, and switches `origin` from HTTPS to the SSH URL.

---

### Question 10 – Fixing the Last Commit Before Pushing
**Level:** Hard

**Commands:**
```bash
git add login.css
git commit --amend -m "Add login page"
git log --oneline
```

**Why this should not be used on a commit already pushed to a shared branch:**
`git commit --amend` replaces the latest commit with a brand-new commit object and a different commit hash, which rewrites history. Using it after pushing to a shared branch causes history divergence for teammates who already pulled the original commit, leading to force-push conflicts or duplicated commits when they sync.
