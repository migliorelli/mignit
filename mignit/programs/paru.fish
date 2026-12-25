set -g desc "aur helper"
set -g method custom
set -g deps base

# get a fresh copy of the pkgbuild
function before
    type -q paru; and return 0

    # not on /tmp, rust builds get big
    set -g paru_dir $HOME/.cache/mignit/paru
    rm -rf $paru_dir
    mg_run git clone https://aur.archlinux.org/paru.git $paru_dir
end

# build it by hand, pacman can't get it
function custom_install
    type -q paru; and return 0

    pushd $paru_dir
    mg_run makepkg -si --needed
    set -l st $status
    popd
    return $st
end

# delete the build folder
function after
    set -q paru_dir; and rm -rf $paru_dir
    return 0
end
