# My very own `dotfiles`

macOS setup managed by [chezmoi](https://www.chezmoi.io/). One repo, one
command, two flavors (work / personal) selected by an interactive prompt at
first init.

## Platforms

- macOS (sole target).

## Setup on a fresh machine

1. **Install Homebrew** — <https://brew.sh>.

2. **Install `chezmoi`**:

    ```sh
    brew install chezmoi
    ```

3. **Set up your SSH key in Bitwarden** (used for both Git signing and
   GitHub auth):

    - Install the [Bitwarden desktop app](https://bitwarden.com/download/)
      separately and sign in.
    - In **Settings → SSH agent**, enable *Use Bitwarden as SSH agent*.
    - Create (or import) an SSH key item in your vault.
    - Copy the public key from the Bitwarden item and save it to
      `~/.ssh/id_ed25519.pub` (Git signing reads this file — see
      `dot_gitconfig.tmpl`). Then `pbcopy < ~/.ssh/id_ed25519.pub` and
      upload it to your GitHub account twice — as an *SSH key* **and**
      as a *signing key*.
    - If you installed Bitwarden from the Mac App Store, use its container
      socket for the initial SSH clone. Run this before step 4:

      ```sh
      export SSH_AUTH_SOCK="$HOME/Library/Containers/com.bitwarden.desktop/Data/.bitwarden-ssh-agent.sock"
      ```

      When the container socket exists and `~/.bitwarden-ssh-agent.sock`
      is unused, `chezmoi apply` creates a symlink there for SSH, fish,
      and Git signing. If you enable the agent later, run `chezmoi apply`
      again with Bitwarden running.

    Bitwarden must be **running and unlocked** for SSH auth and Git
    signing to work; every use surfaces an approval prompt in the
    desktop app.

4. **Bootstrap with chezmoi**:

    ```sh
    chezmoi init --apply https://github.com/yoannchaudet/dotfiles.git
    ```

    You will be asked once:

    > Is this a work or personal machine? \[work / personal\]

    The answer is saved to `~/.config/chezmoi/chezmoi.toml` and drives which
    Homebrew packages are installed, among other things.

    Everything else (symlinks, Brewfile install, Fish + Tide + Dracula theme,
    Mononoki font, Git signing setup, Rust) is taken care of by `chezmoi
    apply`.

5. Sign out and back in for shell / theme changes to fully apply. 🤘

## Day-to-day commands

| Command | What it does |
| --- | --- |
| `chezmoi edit <target>`     | Edit a managed file via the source (auto-syncs) |
| `chezmoi diff`              | Preview pending changes |
| `chezmoi apply`             | Apply pending changes (run scripts as needed) |
| `chezmoi update`            | `git pull` the dotfiles repo, then `apply` |
| `chezmoi cd`                | Drop into the source tree (the repo) |
| `chezmoi edit-config`       | Edit `~/.config/chezmoi/chezmoi.toml` (e.g. switch profile) |
| `brew_drift`                | List Homebrew leaves / casks installed but not in `~/.Brewfile` |
| `new_gh_repo`               | Create a personal repository and require full-length commit SHAs for actions before the first push if GitHub Actions is enabled |
| `audit_gh_repos [REPO]`     | Check all personal repositories or specify one by name, as in `audit_gh_repos dotfiles`. Use `--report-only` to skip interactive repairs. |

## Switching profile later

```sh
chezmoi edit-config         # change profile = "..."
chezmoi apply               # re-render templates, re-run brew bundle
```

## Notes

- [`Fish`](https://fishshell.com/) is my shell and [`Tide`](https://github.com/IlanCosman/tide) its prompt
- [`Dracula`](https://draculatheme.com/) is the terminal theme
- Git commits are signed with the SSH key
- SSH keys live in [Bitwarden](https://bitwarden.com/help/ssh-agent/);
  fish exports `SSH_AUTH_SOCK` and `~/.ssh/config` sets `IdentityAgent`
  to Bitwarden's Unix socket so both shell and GUI clients route through
  it. Bitwarden desktop must be running and unlocked.
- See [`AGENTS.md`](./AGENTS.md) for the layout of this repo and how to
  modify it
