# copy this to mignit/programs/<name>.fish and edit
# the file name is the program name: mignit install <name>

# shows up on mignit list
set -g desc "what this program is"

# how to install: pacman, aur, flatpak or custom
set -g method pacman

# package id for that method, can be more than one (ignored on custom)
set -g id package-name

# other program files it needs first, delete if none
# set -g deps paru.fish flatpak.fish

# pacman only, lets pacman ask stuff (like gpu drivers)
# set -g ask yes

# optional, runs before installing (prep)
# must be safe to run again
function before
    mg_msg "preparing..."
end

# only for method custom, uncomment and do the whole install here
# return non zero if it fails
# function custom_install
#     type -q my-program; and return 0   # already installed
#
#     set -l dir (mktemp -d); or return 1
#     mg_run git clone https://example.com/my-program.git $dir; or return
#     mg_run make -C $dir; or return
#     mg_run sudo make -C $dir install; or return
#     rm -rf $dir
# end

# optional, runs only if the install worked (cleanup or setup)
function after
    mg_msg "done!"
    # mg_run sudo systemctl enable --now my-service
end