source ./scripts/utils.sh

 symlink() {
   filePath=$(grealpath $1)
   [ ! -e "$HOME/$2$1" ] && ln -sfv $filePath "$HOME/$2$1"
 }

log_info "Creating symlinks ..."

# remove any existing version
rm ~/.zshrc

pushd ./dots

dots=(
  ackrc
  aerospace.toml
  aliases
  alacritty.common.toml
  batconfig
  ctags
  curlrc
  editorconfig
  functions
  gitconfig
  gitignore
  gitmessage
  hushlogin
  skhdrc
  ripgreprc
  rgignore
  tmux.conf
  wgetrc
  zshrc
)

for dotfile in ${dots[*]}; do
  symlink "$dotfile" .
done

# Files that need slightly different symlink
mkdir -p "$HOME/.config/nvim/"
[ ! -e "$HOME/.config/nvim/coc-settings.json" ] && ln -sfv $(grealpath coc-settings.json) "$HOME/.config/nvim/coc-settings.json"
[ ! -e "$HOME/.config/nvim/init.lua" ] && ln -sfv $(grealpath init.lua) "$HOME/.config/nvim/init.lua"
[ ! -e "$HOME/.config/starship.toml" ] && ln -sfv $(grealpath starship.toml) "$HOME/.config/starship.toml"
[ ! -e "$HOME/.config/mise.toml" ] && ln -sfv $(grealpath mise.toml) "$HOME/.config/mise.toml"

mkdir -p "$HOME/.config/btop"
[ ! -e "$HOME/.config/btop/btop.conf" ] && ln -sfv $(grealpath btop.conf) "$HOME/.config/btop/btop.conf"

mkdir -p "$HOME/.config/tmux-snaglord"
[ ! -e "$HOME/.config/tmux-snaglord/config.toml" ] && ln -sfv $(grealpath tmux-snaglord.toml) "$HOME/.config/tmux-snaglord/config.toml"

mkdir -p "$HOME/.config/yazi"
[ ! -e "$HOME/.config/yazi/yazi.toml" ] && ln -sfv $(grealpath yazi.toml) "$HOME/.config/yazi/yazi.toml"
[ ! -e "$HOME/.config/yazi/keymap.toml" ] && ln -sfv $(grealpath keymap.toml) "$HOME/.config/yazi/keymap.toml"
[ ! -e "$HOME/.config/yazi/theme.toml" ] && ln -sfv $(grealpath yazi-theme.toml) "$HOME/.config/yazi/theme.toml"
[ ! -e "$HOME/.config/yazi/flavors" ] && ln -sfv $(grealpath ../yazi/flavors) "$HOME/.config/yazi/flavors"


mkdir "$HOME/.ssh"
[ ! -e "$HOME/.ssh/config" ] && ln -sfv $(grealpath ssh-config) "$HOME/.ssh/config"

mkdir "$HOME/.vscode"
[ ! -e "$HOME/.vscode/init.vim" ] && ln -sfv $(grealpath vscode.vim) "$HOME/.vscode/init.vim"

mkdir -p "$HOME/.claude/skills"
[ ! -e "$HOME/.claude/CLAUDE.md" ] && ln -sfv $(grealpath ../claude/CLAUDE.md) "$HOME/.claude/CLAUDE.md"
[ ! -e "$HOME/.claude/statusline-command.sh" ] && ln -sfv $(grealpath ../claude/statusline-command.sh) "$HOME/.claude/statusline-command.sh"
[ ! -e "$HOME/.claude/keybindings.json" ] && ln -sfv $(grealpath ../claude/keybindings.json) "$HOME/.claude/keybindings.json"
# claude code rewrites settings.json, so merge the status line in instead of linking it
[ ! -e "$HOME/.claude/settings.json" ] && echo '{}' > "$HOME/.claude/settings.json"
settings=$(jq -s '.[0] * .[1]' "$HOME/.claude/settings.json" ../claude/statusline.json) && echo "$settings" > "$HOME/.claude/settings.json"
# link each skill on its own so claude.ai synced skills stay out of the repo
for skill in ../claude/skills/*; do
  [ ! -e "$HOME/.claude/skills/$(basename $skill)" ] && ln -sfv $(grealpath $skill) "$HOME/.claude/skills/$(basename $skill)"
done

# just copy this so it can be changed per mac
cp ./alacritty.toml "$HOME/.alacritty.toml"

popd

# Directories

symlink applescript .
symlink bin .
symlink tmuxinator .

log_success "Symlinks created!"
