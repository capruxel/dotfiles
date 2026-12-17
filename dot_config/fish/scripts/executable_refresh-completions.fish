#!/usr/bin/env fish

set -g completion_dir (path normalize (path dirname (status filename))/../completions)
mkdir -p $completion_dir

function generate
    set -l name $argv[1]

    if not command -q $name
        printf 'skip  %-10s command not found\n' $name
        return
    end

    set -l output "$completion_dir/$name.fish"

    if command $argv >"$output.tmp"; and test -s "$output.tmp"
        mv "$output.tmp" "$output"
        printf 'done  %s\n' $name
    else
        rm -f "$output.tmp"
        printf 'error %s\n' $name >&2
    end
end

generate docker completion fish
generate omp completions fish
generate chroncal completion fish
generate rex completion fish
generate kst completions fish
