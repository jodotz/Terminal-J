# How to use Terminal-J

New here? Start with the [README](README.md) to install Terminal-J.

**Contents:** [The tabs](#the-tabs) · [Console](#console) · [Interface](#interface) · [Settings](#settings) · [Linux](#linux) · [Troubleshooting](#troubleshooting)

---

## The tabs

Terminal-J has three tabs at the top: **Console**, **Interface** and **Settings**. Click one to switch, or press **Ctrl+Tab** to cycle through them (**Ctrl+Shift+Tab** goes back).

---

## Console

This is Git Bash on Windows, and [your own shell](#linux) on Linux. Your prompt shows who you are, the folder you're in and, inside a repository, the current branch:

```
you@your-pc MINGW64 ~/Projects/my-game (main)
$ git status
```

**Handy keys**

| Keys | What it does |
| --- | --- |
| **Up / Down** | Scroll through commands you've typed before (remembered between sessions) |
| **Tab** | Finish what you're typing: git commands, branch names, files and folders |
| **Ctrl+C** | Copy selected text, or stop the command that's running if nothing is selected |
| **Ctrl+L** | Clear the screen |

**Extra commands** that only Terminal-J understands:

| Command | What it does |
| --- | --- |
| `help` | Lists these commands and the keyboard shortcuts |
| `save` | Saves the folder you're in to your **Saved** list (or `save some/folder`) |
| `saved` | Lists your saved folders, each with the `cd` command that gets you there |
| `terminal` | Linux only: opens your terminal app in the folder you're in |
| `history` | Shows the commands you've typed |
| `clear` or `cls` | Clears the screen |
| `exit` | Closes Terminal-J |

---

## Interface

**When the buttons are grayed out:** the Interface and the Console share one shell, and it does one thing at a time. While a command is running you'll see **Wait! A process is currently running**, with the command's name. Press **Show Console** to watch it, answer a question it's asking, or stop it with **Ctrl+C**.

### Changing folders (CD)

Press **CD** to open the folder browser.

- **Double-click** a folder to go inside it. Folders that are git repositories show in **green**.
- Use **<** to go back and **^** (or Backspace) to go up a level, or type or paste a path into the bar.
- Press **cd here** (or **cd *folder*** when one is selected) to move there. You'll see the `cd` command run in the Console.

**Going back to where you were last time**

Terminal-J remembers the last folder you were in. Next time you open it, a **Previously Used** section with that folder's name appears under **CD**. Click it to jump straight back; the `cd` runs in the Console like any other jump. Hover over it to see the full path. It doesn't show if that folder is gone or you're already in it.

**Saving folders you use a lot**

- Press **Save folder** to pin the folder you're looking at to the **SAVED** list on the left.
- **Click** a saved folder to look inside it, **double-click** it to jump straight there, and **right-click** it to remove it.
- Click the **SAVED** or **PLACES** heading to fold that list away.

### Who you're committing as

In the top-right corner of every tab, **Committing as** shows, in cyan, the name git stamps on your commits. To change it, go to **Settings → Git name and email**.

### Git buttons

Once you've picked a folder, a **GIT** section appears under CD. Which buttons you see depends on whether the folder is already a git repository.

Each button opens a panel listing the different ways to run that command. Under each command is a note on what it does; click **> what it does** to fold it open or closed. The bottom of the panel shows the **exact command** that will run, and it updates as you choose. Press **Run** to send it to the Console.

#### In a folder that isn't a repository yet

**Init: start a repository**
- **Connect to a repo I made on GitHub:** the easiest way to get a project onto GitHub.
  1. Create an empty repository on GitHub and copy its URL.
  2. Paste the URL, check the branch name (`main`) and first commit message, then press **Run**.
  3. Terminal-J runs these steps in order, stopping if one fails:
     ```bash
     git init -b main
     git remote add origin <your-url>
     git add -A
     git commit -m "Initial commit"
     git push -u origin main
     ```
  4. The first time you push, Git may open a window asking you to sign in to GitHub.

  If you created the GitHub repo with a README, license or .gitignore, tick the box for that. Terminal-J will pull those files down before pushing.
- **`git init -b <branch>`** or **`git init`:** just make a local repository.

**Clone: download a repository**
- **`git clone <url>`:** copies it into a new folder named after the repository.
- **`git clone <url> <folder>`:** same, with a folder name you choose.
- **`git clone <url> .`:** copies it into the folder you're in (the folder must be empty).
- Leave **cd into the new folder afterward** ticked to jump straight in.

#### Inside a repository

| Button | What it's for | Options |
| --- | --- | --- |
| **Status** | See what's changed and what's staged | Runs `git status` right away |
| **Add** | Choose what goes into your next commit | `git add .` (this folder down) · `git add -A` (everything) · `git add -u` (only files git already tracks) · `git add <files>` (pick from a list of changed files) |
| **Commit** | Save your staged changes with a message | `-m` (normal) · `-am` (stage tracked files and commit in one go) · `--amend -m` (rewrite the last commit) · `--amend --no-edit` (add to the last commit) |
| **Push** | Upload your commits to GitHub | `git push` · `git push -u origin <branch>` (a branch's first push; picked for you automatically when needed) · `git push --force-with-lease` (only after amending or rebasing pushed commits) · `git push --tags` |
| **Pull** | Get the latest commits from GitHub | `git pull` · `git pull --rebase` (keeps history in a straight line) · `git pull --ff-only` (only updates if it's safe to without merging) |

The panels warn you about common mix-ups, like trying to commit when nothing is staged, pulling on a branch that isn't connected to GitHub yet, or pushing when GitHub has commits you haven't pulled.

**The everyday loop:** **Add** → **Commit** → **Push**. Before you start working, **Pull** to get any changes made elsewhere.

---

## Settings

### Git name and email

At the top of Settings you can set the name and email that go on your commits. Your email stays **hidden until you hover over it**. Pick **For every repository (--global)** (what you usually want) or **For the current repository only** (handy for a second GitHub account), then press **Save**. That runs the real commands in the Console:

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

> **Commits showing under the wrong GitHub account?** GitHub matches commits to accounts by **email**. Set the email to one on your GitHub account. To keep your real address private, use the noreply address from **GitHub → Settings → Emails**.

### Window Skin

Pick a skin from the list to change the colors of the whole app. To make it your own, click any color under **INTERFACE** or **CONSOLE** and choose a new one; you'll see the change right away, with a sample of the Console underneath. Terminal-J remembers your changes to each skin separately. **Reset colors** puts the current skin back to how it came.

### Other settings

| Setting | What it does |
| --- | --- |
| **Shell** (Linux) | Which shell the Console uses. See [Linux](#linux). |
| **Terminal app** (Linux) | Which app **Open Terminal** opens. |
| **Switch to the Console after an Interface action** | On by default, so you see every command that runs. Turn it off to stay in Interface mode. |
| **Explain git commands in Interface panels** | Whether each command's *what it does* note starts open. Turn it off once you know the commands; you can still open any note by clicking it. |
| **Show who you commit as in the top bar** | Shows or hides **Committing as** in the top-right corner. |
| **Also show your git email** | Shows your email next to your name in the top bar. Off by default, so it isn't on screen in streams or screenshots. |
| **Default branch for git init** | The branch name Init suggests (`main` unless you change it). |
| **Your Terminal-J data → Open folder** | Opens the folder where Terminal-J keeps your settings, saved folders and history. |

Your saved folders (`saved_dirs.txt`) and history (`history.txt`) are plain text files, so you can back them up or edit them by hand.

---

## Linux

**Your shell.** Terminal-J starts with your login shell and supports Bash, Zsh, Fish, KornShell, Yash, Dash, Ash and sh. Pick another installed one in **Settings → Shell**. Nushell, Elvish and Xonsh aren't supported, because the commands Terminal-J teaches don't work the same way in them.

**Your aliases.** Terminal-J doesn't load the parts of `.bashrc` or `.zshrc` meant for a full terminal, so aliases set there won't be available. In Bash or Zsh, you can still make one with `alias` and it lasts until you close Terminal-J.

**Open Terminal.** Some programs need a full terminal window: `nvim`, `htop`, `lazygit`, `gh auth login`. Press **Open Terminal** under **CD** (or type `terminal`) to open your terminal app in the same folder. On Omarchy, **System default** opens the terminal you've chosen as your default.

**Signing in to GitHub.** When git, ssh or sudo needs a username or password, the Console asks and your next line is the answer. Passwords are hidden and never saved in your history. GitHub doesn't accept your account password here, so the easiest way is the GitHub CLI: press **Open Terminal** and run `gh auth login` once. Pushing then works without asking.

**Adding it to your app launcher.** Create `~/.local/share/applications/terminal-j.desktop` with this inside, using your own folder and username:

```ini
[Desktop Entry]
Type=Application
Name=Terminal-J
Exec=/home/you/Apps/Terminal-J/Terminal-J.x86_64
Categories=Development;
```

---

## Troubleshooting

**"Git Bash (bash.exe) was not found"**
Install [Git for Windows](https://git-scm.com/download/win), then restart Terminal-J.

**Linux: "Permission denied" when starting Terminal-J**
Run `chmod +x Terminal-J.x86_64` in its folder. Zip files made on Windows don't keep that permission.

**A command seems stuck**
Some commands wait for you to type an answer, like a yes/no prompt. Type it in the Console and press Enter. To give up on a command, press **Ctrl+C**. On Windows, Terminal-J restarts the shell in the same folder. On Linux it stops just that command; if the command won't stop, press it again to restart the shell.

**Git opened Notepad (or a terminal window with an editor on Linux)**
Git opens an editor when it needs a longer message, for example during a merge. Write the message, save and close it, and git carries on. To avoid this, give commit messages with `-m` (the Commit button does this for you).

**Push was rejected**
The GitHub copy has commits you don't have yet. Use **Pull** first, then push again.
