function y --description 'Yazi wrapper that follows cwd on exit'
    set -l tmp (mktemp -t yazi-cwd.XXXXXX)

    command yazi $argv --cwd-file="$tmp"

    if read -z cwd <"$tmp"
        if test -n "$cwd"; and test "$cwd" != "$PWD"; and test -d "$cwd"
            builtin cd -- "$cwd"
        end
    end

    rm -f -- "$tmp"
end
