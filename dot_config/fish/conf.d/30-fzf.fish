status is-interactive; or return
command -q fzf; or return

set -l fzf_config_dir "$XDG_CONFIG_HOME/fzf"

# Global options
set -l opts

for file in \
    "$fzf_config_dir/ui.opts" \
    "$fzf_config_dir/colors.opts" \
    "$fzf_config_dir/native.opts"

    if test -r "$file"
        set -a opts (string collect < "$file")
    end
end

if test (count $opts) -gt 0
    set -gx FZF_DEFAULT_OPTS (string join -- \n $opts | string collect )
end
