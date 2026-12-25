set -g desc "32 bit repo"
set -g method custom

# uncomment [multilib] on pacman.conf if it's still off
function custom_install
    contains -- multilib (pacman-conf --repo-list); and return 0

    # only touches the lines from #[multilib] to its #Include
    mg_run sudo sed -i '/^#\[multilib\]$/,/^#Include/ s/^#//' /etc/pacman.conf; or return

    # full upgrade, partial ones break arch
    mg_run sudo pacman -Syu; or return

    contains -- multilib (pacman-conf --repo-list)
end
