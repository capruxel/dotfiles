status is-interactive; or return

# Common
abbr -a mv 'mv -v'
abbr -a cp 'cp -v'
abbr -a rm 'rm -v'

abbr -a md 'mkdir -p'

# Git
abbr -a g 'git'
abbr -a gi 'git'
abbr -a gti 'git'

abbr -a -c git a 'add'
abbr -a -c git aa 'add --all'
abbr -a -c git ci 'commit'
abbr -a -c git cim 'commit -m'
abbr -a -c git co 'checkout'
abbr -a -c git br 'branch'
abbr -a -c git st 'status'
abbr -a -c git s 'status -s'
abbr -a -c git sw 'switch'
abbr -a -c git df 'diff'
abbr -a -c git dfs 'diff --staged'
abbr -a -c git lg 'log --oneline --graph'
abbr -a -c git la 'log --oneline --graph --all'
abbr -a -c git cl 'clone'
abbr -a -c git wt 'worktree'

# uv
abbr -a uvr 'uv run'
abbr -a uva 'uv add'

abbr -a cz 'chezmoi'

abbr -a frefreshcomp "$__fish_config_dir/scripts/refresh-completions.fish"

# VI-style command line editing.
fish_vi_key_bindings

# Keep common shortcuts in insert mode.
bind -M insert ctrl-a beginning-of-line
bind -M insert ctrl-e end-of-line

# Edit current command line in $EDITOR from normal mode.
bind -M default v edit_command_buffer

if not set -q ZMX_SESSION; and command -q zp
    bind -M default ctrl-\\ 'zp; commandline -f execute'
    bind -M insert ctrl-\\ 'zp; commandline -f execute'
end
