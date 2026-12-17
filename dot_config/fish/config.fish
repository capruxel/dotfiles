# Fish configuration is organized under conf.d/.
function fish_greeting
    # Show once per terminal, not in nested shells or split panes
    set -q FASTFETCH_SHOWN; and return
    set -gx FASTFETCH_SHOWN 1
    command -q fastfetch; and fastfetch
end
