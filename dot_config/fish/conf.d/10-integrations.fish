status is-interactive; or return

command -q zoxide; and zoxide init fish | source
command -q direnv; and direnv hook fish | source
command -q atuin; and atuin init fish --disable-up-arrow | source

if command -q oh-my-posh; and test -r "$XDG_CONFIG_HOME/oh-my-posh/config.yaml"
    oh-my-posh init fish --print \
        --config "$XDG_CONFIG_HOME/oh-my-posh/config.yaml" \
        --strict \
        | source
end
