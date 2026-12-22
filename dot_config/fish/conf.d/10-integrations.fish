# Non-interactive shells (scripts, editors) only need mise shims
if not status is-interactive
    command -q mise; and mise activate fish --shims | source
    return
end

# mise goes first: tools below may be installed by it
command -q mise; and mise activate fish | source
command -q zoxide; and zoxide init fish | source
command -q atuin; and atuin init fish --disable-up-arrow | source

if command -q oh-my-posh; and test -r "$XDG_CONFIG_HOME/oh-my-posh/config.yaml"
    oh-my-posh init fish --print \
        --config "$XDG_CONFIG_HOME/oh-my-posh/config.yaml" \
        --strict \
        | source
end
