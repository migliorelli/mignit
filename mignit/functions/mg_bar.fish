# draw the loading bar, used by every b* function
# usage: mg_bar percent [extra info]
function mg_bar --description 'draw progress bar'
    set -l n (math "floor($argv[1] * 30 / 100)")
    set -l full (string repeat -n $n █)
    set -l empty (string repeat -n (math "30 - $n") ░)

    # \r goes back to line start, \033[K clears it
    printf '\r\033[K\033[32m%s\033[90m%s\033[0m %3s%%  %s' "$full" "$empty" $argv[1] "$argv[2..]"
end
