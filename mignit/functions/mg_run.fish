# run a command and complain if it fails (returns, never closes your shell)
function mg_run --description 'run or warn'
    $argv
    set -l st $status
    test $st -eq 0; or mg_msg "Command failed ($st): $argv" >&2
    return $st
end
