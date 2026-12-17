command -q eza; or return

set -gx EZA_ICONS_AUTO 1
set -gx EZA_ICON_SPACING 1

abbr -a l 'eza --group-directories-first --hyperlink -- '
abbr -a ll 'eza -lh --group-directories-first --hyperlink -- '
abbr -a la 'eza -lah --group-directories-first --hyperlink -- '

abbr -a lt 'eza -lh --sort=modified --hyperlink -- '
abbr -a lsz 'eza -lh --sort=size --reverse --hyperlink -- '

abbr -a lr 'eza -T --hyperlink -- '
abbr -a ltr 'eza -T -L 2 --hyperlink -- '

abbr -a lg 'eza -la --git --group-directories-first --hyperlink -- '
abbr -a lgi 'eza -T -L 3 --git-ignore -- '
