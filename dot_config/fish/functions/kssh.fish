function kssh --description 'Kitty SSH wrapper'
    if set -q KITTY_WINDOW_ID
        command kitten ssh $argv
    else
        command ssh $argv
    end
end
