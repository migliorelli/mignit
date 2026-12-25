# move with a loading bar, follows rsync path rules (dir/ means its content)
function bmv --description 'move with progress bar'
    if test (count $argv) -lt 2
        mg_msg "Usage: bmv source... dest" >&2
        return 1
    end

    set -l sources $argv[1..-2]
    set -l dest $argv[-1]

    # moving something onto itself would delete it, so block that
    for src in $sources
        set -l target $dest
        if test -d $dest; and not string match -q '*/' -- $src
            set target $dest/(path basename $src)
        end
        if test "$src" -ef "$target"
            mg_msg "$src and $target are the same" >&2
            return 1
        end
    end

    bcp --remove-source-files $sources $dest; or return

    # rsync leaves empty folders behind
    for src in $sources
        test -d $src; and find $src -depth -type d -empty -delete
    end
    return 0
end
