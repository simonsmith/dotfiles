# Server dotfiles

Shell aliases and a starship prompt for Ubuntu servers. The login shell stays
bash, so tools that run commands over SSH, such as Forge, are not affected.
Ubuntu's `~/.bashrc` loads `~/.bash_aliases` in interactive shells only.

| File            | Copied to                 |
| --------------- | ------------------------- |
| `bash_aliases`  | `~/.bash_aliases`         |
| `starship.toml` | `~/.config/starship.toml` |

Aliases for one server only, such as a `cd` into its app, go in
`~/.bash_aliases.local` on that server. `bash_aliases` loads it if present.

## Install

From this folder, with `<host>` set up in `~/.ssh/config`:

```bash
host=<host>
ssh -t "$host" 'sudo apt-get install -y eza bat fzf starship'
ssh "$host" 'mkdir -p ~/.config'
scp bash_aliases "$host":.bash_aliases
scp starship.toml "$host":.config/starship.toml
```

The first command asks for the user's sudo password. Open a new SSH session to
load the changes. To update, run the two `scp` commands again.
