set -q XDG_CONFIG_HOME; or set -gx XDG_CONFIG_HOME "$HOME/.config"

# Use GCR's SSH agent without replacing an agent forwarded by SSH.
if not set -q SSH_AUTH_SOCK
    set -l gcr_runtime_dir "$XDG_RUNTIME_DIR"
    test -n "$gcr_runtime_dir"; or set gcr_runtime_dir "/run/user/"(id -u)
    test -S "$gcr_runtime_dir/gcr/ssh"; and set -gx SSH_AUTH_SOCK "$gcr_runtime_dir/gcr/ssh"
end

# SSH tooling often runs non-interactive commands through the login shell.
# Keep fish customizations interactive-only so remote commands stay predictable.
if not status is-interactive
    return
end

# Inicializando o Claude Code, Starship, Zoxide, FZF e ferramentas locais
# Inclui ~/.local/bin no PATH para comandos como `pup`.
if test -d "$HOME/.local/bin"
    fish_add_path "$HOME/.local/bin"
end

if test -d "$HOME/.cargo/bin"
    fish_add_path "$HOME/.cargo/bin"
end

if type -q starship
    starship init fish | source
end

if type -q zoxide
    zoxide init fish | source
end

if type -q fzf
    fzf --fish | source
end

# Removendo a saudação do Fish
set -g fish_greeting ""

# Set/fix Tmuxifier root path if needed
if test -z $TMUXIFIER
    set -gx TMUXIFIER "$HOME/.tmuxifier"
end

# Add `bin` directory to `$PATH`
if not contains "$TMUXIFIER/bin" $PATH
    set -gx PATH "$TMUXIFIER/bin" $PATH
end

# Se `tmuxifier` estiver disponível, e `$TMUXIFIER_NO_COMPLETE` não estiver definido, então carregue a conclusão de shell do Tmuxifier
if test -n (which tmuxifier 2>/dev/null); and test -z $TMUXIFIER_NO_COMPLETE
    source "$TMUXIFIER/completion/tmuxifier.fish"
end

# Add asdf binaries to PATH
if test -d "$HOME/.asdf"
    set -gx PATH "$HOME/.asdf/shims" "$HOME/.asdf/bin" $PATH
end

# Força o carregamento de todas as funções personalizadas
if test -d ~/.dotfiles/shell/fish/functions
    for file in ~/.dotfiles/shell/fish/functions/*.fish
        source $file
    end
end

# Configurações do FZF
set -gx FZF_CTRL_T_OPTS "--preview 'if test -d {}; eza --tree --color=always {} | head -200; else bat -n --color=always {}; end'"
set -gx FZF_DEFAULT_OPTS "--walker-skip .git,node_modules,dist --layout reverse --border top --height 40% --style full"
set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --color=always {} | head -200'"
