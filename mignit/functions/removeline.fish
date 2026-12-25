# remove lines that match exactly from a file
function removeline --description 'remove exact line from file'
    set -l file $argv[1]
    set -l line $argv[2]

    if not test -f "$file"
        mg_msg "File $file does not exist" >&2
        return 1
    end

    set -l tmp (mktemp); or return 1

    # -F no regex, -x whole line, -v keep everything else
    grep -Fxv -- "$line" "$file" >$tmp
    if test $status -gt 1 # 1 just means nothing left
        rm -f $tmp
        return 1
    end

    # cat instead of mv, keeps perms and symlinks
    cat $tmp >"$file"
    set -l st $status
    rm -f $tmp
    return $st
end
