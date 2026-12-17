function keka --description 'Keka CLI wrapper'
    set -l keka_bin /Applications/Keka.app/Contents/MacOS/Keka

    if not test -x "$keka_bin"
        echo "keka: Keka CLI is not available on this system" >&2
        return 127
    end

    "$keka_bin" \
        --ignore-file-access \
        --cli \
        $argv
end
