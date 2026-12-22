<p align="center">
  <img src="icon.ico" width="128" alt="Terminal-J icon">
</p>

<h1 align="center">Terminal-J</h1>

<p align="center">
  A friendlier way to use <b>git in the terminal</b>, on Windows and Linux: shortcuts for everyday git work that also teach you the real commands as you go.
</p>

<p align="center"><b>Version 0.4</b> · <a href="HOW-TO-USE.md">How to use</a> · <a href="CHANGELOG.md">Changelog</a></p>

---

## What is Terminal-J?

Terminal-J is an app for Windows and Linux that runs a real shell inside a cleaner window: Git Bash on Windows, or your own shell (Bash, Zsh, Fish and others) on Linux. It has two sides:

- **Console:** works just like your normal terminal. Type any command you normally would.
- **Interface:** buttons for common jobs like changing folders, starting a repo, cloning, staging, committing, pulling and pushing.

Every button types a **real git command** into the Console and switches you there, so you see exactly what ran and what it printed. The more you use it, the more you'll know the commands yourself. That's the point.

## Features

- **Console:** a real shell with tab completion, command history and colour output
- **Folder browser** with saved folders you can jump back to, plus a **Previously Used** button that reopens the folder you were in last time
- **Git buttons** for init, clone, status, add, commit, push and pull, each explaining its options and showing the exact command before it runs
- **One-click GitHub setup:** connect a folder to a repo you made on GitHub, from init all the way to the first push
- **Committing as** in the top bar, so you always know which name your commits go out under. Change your git name and email in Settings; your email stays hidden.
- **Window Skins:** eight color themes for the Interface and Console, and you can change any color

## Installing

### Windows

1. Install **[Git for Windows](https://git-scm.com/download/win)** if you don't have it. Terminal-J uses its Git Bash, so it won't start without it. The default install options are fine.
2. Download the latest **Terminal-J** zip from the [Releases](../../releases) page.
3. Unzip it anywhere you like, for example `C:\Tools\Terminal-J`. Keep all the files together.
4. Run **`Terminal-J.exe`**.

> **Tip:** To open Terminal-J in a particular folder, make a shortcut and add `-- C:\path\to\folder` after the program path, or run `Terminal-J.exe -- C:\path\to\folder`.

### Linux

1. Make sure **git** is installed (on Omarchy and other Arch-based systems: `sudo pacman -S git`).
2. Download the latest **Terminal-J Linux** zip from the [Releases](../../releases) page and unzip it, for example into `~/Apps/Terminal-J`. Keep all the files together.
3. Let it run as a program, then start it:
   ```bash
   cd ~/Apps/Terminal-J
   chmod +x Terminal-J.x86_64
   ./Terminal-J.x86_64
   ```

To add it to your app launcher, see [Linux](HOW-TO-USE.md#linux) in the guide.

## Learn more

- 📖 **[How to use Terminal-J](HOW-TO-USE.md):** every tab, button and shortcut, step by step
- 📝 **[Changelog](CHANGELOG.md):** what's new in each version
