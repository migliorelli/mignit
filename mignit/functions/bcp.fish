# copy with a loading bar (bar cp)
function bcp --description 'rsync with progress bar'
    echo
    rsync -ah --info=progress2 --no-i-r --outbuf=N $argv |
    stdbuf -o0 tr '\r' '\n' |
    while read -l line
        # grab size, percent, speed and time from rsync output
        set -l p (string match -r '^\s*(\S+)\s+(\d+)%\s+(\S+)\s+(\S+)' -- $line)
        or continue

        mg_bar $p[3] "$p[2]  $p[4]  ETA $p[5]"
    end
    set -l st $pipestatus[1] # rsync status, not the loop one
    echo
    return $st
end
