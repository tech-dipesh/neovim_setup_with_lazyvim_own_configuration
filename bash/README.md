# Workspace
My personal dotfiles and shell configuration for development on Windows (Git Bash).

## Key Custom Commands

- `topcount`: Analyzes the current project and returns the 6 largest files by line count.
- `catall`: Outputs the contents of all source files, ignoring dependencies and binaries.
- `finda`: A fast, case-insensitive text search using ripgrep (excluding node_modules).
- `killport`: Kills a process running on a specific port (e.g., `killport 3000`).
- `extract`: Extracts any archive format (zip, tar, rar, 7z) using a single command.
- `nuke`: Deletes node_modules and lockfiles, then runs a fresh pnpm install.
- `pyclean`: Recursively deletes all `__pycache__` and `.pytest_cache` folders.
- `mkcd`: Creates a new directory and instantly navigates into it.
- `cpen`: Copies `.env.example` to `.env` for quick local setup.

## Shell Key Things
- `| clip`: Pipes any command output directly to the Windows clipboard.
- `powershell.exe Get-Clipboard`: Pastes clipboard contents directly into the terminal.
- `Ctrl + R`: Opens an interactive fuzzy search for your command history (via fzf).
- `gpr`: Runs a fast `git pull --rebase` to keep branch history linear.
- `gclean`: Deletes all local Git branches that have already been merged into main.
- `eb`: Quickly opens the `.bashrc` file in Neovim for editing.
- `source`: Instantly reloads the `.bashrc` file without restarting the terminal.
- `plogin`: Logs into PostgreSQL securely using local `.pgpass` credentials.