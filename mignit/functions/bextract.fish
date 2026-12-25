# extract tar.* or zip with a loading bar
# usage: bextract file [dest]
function bextract --description 'extract with progress bar'
    set -l file $argv[1]
    set -l dest $argv[2]
    test -n "$dest"; or set dest .

    if not test -f "$file"
        mg_msg "File $file does not exist" >&2
        return 1
    end
    mkdir -p $dest; or return

    set -g _mg_status 1 1

    # pv prints the percent on stderr, bsdtar figures out the format
    begin
        pv -n $file | bsdtar -xf - -C $dest
        set _mg_status $pipestatus
    end 2>&1 | while read -l line
        if string match -qr '^\d+$' -- $line
            mg_bar $line
        else
            echo \n$line >&2 # real errors
        end
    end
    echo

    set -l st $_mg_status
    set -e _mg_status
    test "$st[1]" = 0 -a "$st[2]" = 0
end
