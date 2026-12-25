# download with a loading bar
# usage: bdl url [file]
function bdl --description 'curl with progress bar'
    set -l url $argv[1]
    set -l out $argv[2]

    # no name given, take it from the url without ?query
    test -n "$out"; or set out (path basename (string replace -r '[?#].*' '' -- $url))

    echo
    # curl writes its progress on stderr, so pipe that one
    curl -fL -o $out $url 2>| stdbuf -o0 tr '\r' '\n' |
    while read -l line
        set -l f (string split -n ' ' -- $line)

        # progress lines have 12 columns and start with a number
        if test (count $f) -eq 12; and string match -qr '^\d+$' -- $f[1]
            mg_bar $f[1] "$f[4]  $f[12]/s  ETA $f[11]"
        else if string match -q 'curl:*' -- $line
            echo \n$line >&2
        end
    end
    set -l st $pipestatus[1]
    echo
    return $st
end
