# workspace

The manifest of the personal repositories that make up the development
workspace (editor, terminal workspace, agent skills and other tooling), and
`ws`, the command that clones, updates and installs them.

Each install is an ordinary git checkout you can edit and commit from, so a
change made on any workstation is a normal commit and reaches the others with
`ws sync`.

## New workstation

```sh
git clone <this repo> ~/projects/workspace
~/projects/workspace/install.sh   # links ws into ~/.local/bin
ws sync                           # clones everything else and installs it
```

Third-party tools (go, cargo, zellij, nvim, ...) are not installed by `ws`.

## Commands

| Command | Does |
| --- | --- |
| `ws sync [NAME...]` | Clone missing repos, fetch the rest, fast-forward the clean ones, then run links and installs for repos that were cloned or changed. `--install` runs every install; `--no-install` none. |
| `ws install [NAME...]` | Create links and run install commands, without touching git. |
| `ws status [NAME...]` | Branch, ahead/behind (as of the last fetch) and dirty state. |
| `ws list [NAME...]` | Name, path and remote. |

`ws sync` never switches branches, stashes, resets or merges. A repo is
fast-forwarded only when its worktree is clean and its current branch tracks an
upstream it can fast-forward to; a dirty, diverged, detached or untracked
checkout is reported as `skipped` and left as it is.

## Manifest

`workspace.toml` lists each repository under `[repo.<name>]`:

```toml
root = "~/projects"

[repo.hive]
remote = "git@github.com:ooshka/hive.git"
install = "./install.sh"

[repo.example]
remote = "git@github.com:ooshka/example.git"
links = [
  { src = "skills/example", dest = "~/.claude/skills/example" },
]
```

- `remote`: clone URL. Without one the repo is local-only and cannot be cloned
  onto a new workstation.
- `path`: checkout path relative to `root`, or absolute (default: the name).
- `install`: shell command run in the checkout. It must be idempotent, since
  `ws` reruns it whenever the repo changes.
- `links`: symlinks into the checkout. An existing real file or directory at a
  `dest` is never replaced.

Adding a repository is a new `[repo.<name>]` entry; a repo with nothing to
install needs only `remote`.
