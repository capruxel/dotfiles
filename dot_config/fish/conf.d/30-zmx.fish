set -q ZMX_SESSION; or return

function _zmx_env_hook --on-event fish_prompt
    for line in (zmx print-env .)
        if string match -q -- "-*" $line
            set -e (string sub -s 2 -- $line)
        else
            set -gx (string split -m 1 "=" $line)
        end
    end
end

if set -q KITTY_INSTALLATION_DIR
    set -g KITTY_SHELL_INTEGRATION enabled

    source "$KITTY_INSTALLATION_DIR/shell-integration/fish/vendor_conf.d/kitty-shell-integration.fish"

    set -p fish_complete_path "$KITTY_INSTALLATION_DIR/shell-integration/fish/vendor_completions.d"
end
