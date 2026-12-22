# Changelog

All notable changes to Terminal-J are listed here, newest first.

## 0.4

### Added
- **Linux support.** On Linux, the Console runs your own shell instead of Git Bash. Bash, Zsh, Fish, KornShell, Yash, Dash, Ash and sh are supported; it starts with your login shell, and **Settings → Shell** lists the others you have installed.
- **Open Terminal** button and `terminal` command (Linux): open your terminal app in the folder you're in. It finds Foot, Alacritty, Ghostty, Kitty and a dozen others, and **Settings → Terminal app** picks which one.
- **Passwords in the Console** (Linux): when git, ssh or sudo needs a username or password, the Console asks for it and hides passwords as you type.
- **Window Skins:** change the colors of the Interface and the Console in Settings. Comes with Terminal-J, Tokyo Night, Catppuccin, Gruvbox, Nord, Rosé Pine, Matrix and Paper (light), and you can change any color in any of them.
- **"Wait! A process is currently running."** While a command runs, the Interface now tells you what's running and why the buttons are off, with a button that takes you to the Console.

### Changed
- Tidier Interface tab: the last folder you used has its own **Previously Used** section so its name fits, the button for the open panel is highlighted, and the top right shows a green **Ready** or orange **Running**.
- Ctrl+C on Linux stops only the running command, so variables you've set are kept.

### Fixed
- Pressing **Run** or **cd here** while a command was running closed the panel and did nothing. Those buttons now wait, and what you typed stays.
- A new repository with no commits yet showed its branch as "detached". It now shows the branch name.

## 0.3.1

### Added
- **Previously Used** button under CD. Terminal-J remembers the last folder you were in, and next time you open it, one click takes you back (`cd` runs in the Console as usual). The button shows the folder's name, and it only appears when that folder still exists and you're not already in it.

## 0.3

### Added
- **Push** button, above Pull: `git push`, `git push -u origin <branch>` (chosen automatically for a branch's first push), `git push --force-with-lease` and `git push --tags`. It shows how many commits are waiting to go up and warns when you need to pull first.

### Changed
- In every git panel, each command's explanation now sits in its own block right under that command, and folds open and closed with **> what it does**. The **Explain git commands** setting now decides whether the notes start open.
- The README and guides now use `icon.ico` for the Terminal-J icon.

## 0.2

### Added
- **Committing as** in the top-right corner of every tab, in cyan. It shows the git name your commits go out under, and turns orange if none is set.
- **Settings → Git name and email:** set `user.name` and `user.email` for every repository (`--global`) or only the current one. The email box stays masked until you hover over it. Save runs the real `git config` commands in the Console.
- **Also show your git email** setting, to show your email next to your name in the top bar (off by default).
- **Show who you commit as** setting, to hide the top-bar name.
- Version number at the bottom of Settings.
- Separate [How to use](HOW-TO-USE.md) guide and this changelog.

### Fixed
- Windows icon now includes every standard size (16, 32, 48, 64, 128 and 256 px), so exports no longer warn about missing icon sizes.

## 0.1

The first release.

### Console
- Real Git Bash session: `cd`, variables, aliases and functions carry over between commands.
- Git Bash style prompt with user, folder and branch, plus colour output.
- Tab completion for git subcommands, aliases, branches, tags and paths.
- Command history (Up/Down), saved between sessions.
- Ctrl+C to copy or stop a command, Ctrl+L to clear.
- Extra commands: `help`, `save`, `saved`, `history`, `clear`/`cls`, `exit`.

### Interface
- **CD:** folder browser that highlights git repositories. Every jump runs the real `cd` command in the Console and switches you there.
- **Saved folders:** pin folders to a **SAVED** list; click to browse, double-click to jump, right-click to remove.
- Collapsible **SAVED** and **PLACES** lists.
- **Git buttons** that appear once you pick a folder. Each one explains every form of its command and previews it before it runs:
  - **Init:** `git init`, `git init -b <branch>`, and **Connect to a repo I made on GitHub** (init → remote → add → commit → push)
  - **Clone:** `git clone <url>`, `<url> <folder>`, `<url> .`, with optional `cd` afterward
  - **Status**, **Add** (`.`, `-A`, `-u`, or pick files), **Commit** (`-m`, `-am`, `--amend`), **Pull** (`--rebase`, `--ff-only`)
- Warnings for common mistakes, such as nothing staged or no upstream branch.

### Settings
- New **Settings** tab: switch to the Console after actions, show or hide git explanations, default branch for `git init`, and open your data folder.
- Ctrl+Tab cycles through Console, Interface and Settings.

### Other
- `<J>` app and window icon.
- README.
