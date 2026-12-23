
export EDITOR="nvim"
export VISUAL="nvim"

# Add /bin/env to path
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

source ~/.config/shell/init.sh
source ~/.config/shell/variables.sh
source ~/.config/shell/zsh/options.sh
source ~/.config/shell/shortcuts.sh


# source all files in the ~/.config/shell/apps dir
for f in ~/.config/shell/apps/*.sh; do
  if [ -r "$f" ] && [ -f "$f" ]; then
    . "$f"
  fi
done

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Worktrunk shell autocomplete
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

export DEVPLAT_USE_ANTHROPIC_CLAUDE_CODE_AUTH=true

# Inserted by de2 installer
[ -f ~/.lattice-magic-zsh ] && source ~/.lattice-magic-zsh

export PATH="$HOME/.local/bin:$PATH"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
