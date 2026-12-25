# mignit

my stuff to finish an arch install without typing the same things again.

it puts some fish functions on your shell and installs programs, one file per program.

## setup

you need a fresh (or not) arch, a normal user with sudo and internet.

```bash
./setup.sh
```

don't run it with sudo. it updates the system, installs fish, makes it your shell and copies mignit to `~/.local/share/mignit`. it doesn't install any program, that's on you.

then open a new terminal. if the shell didn't change, log out and back in.

## using it

```bash
mignit list                   # what's there
mignit install firefox        # just one
mignit install steam spotify  # a few
mignit install all            # everything on programs/
```

install `base` first, the loading bar functions need stuff from it.

deps come first on their own, so `mignit install spotify` gets `base` and `paru` before spotify. if something fails, whatever needs it gets skipped and you see the list at the end.

aur stuff asks before installing. read the pkgbuild, seriously.

## adding a program

```bash
cp examples/example.fish mignit/programs/obs.fish
micro mignit/programs/obs.fish
./setup.sh
mignit install obs
```

no micro yet? use whatever editor you have.

a simple one is just this:

```fish
set -g desc "screen recorder"
set -g method pacman
set -g id obs-studio
```

what you can put there:

| thing | what it is |
|---|---|
| `desc` | shows up on `mignit list` |
| `method` | `pacman`, `aur`, `flatpak` or `custom` |
| `id` | package name, can be more than one |
| `deps` | other program files it needs, like `paru.fish` |
| `ask` | pacman only, lets it ask you stuff |
| `before` | function, runs before installing |
| `custom_install` | function, the whole install when method is `custom` |
| `after` | function, runs if the install worked |

`aur` programs need `set -g deps paru.fish`, and `flatpak` ones need `set -g deps flatpak.fish`.

`before` and `after` run every time, so make sure running twice doesn't break anything.

## functions

| name | what it does |
|---|---|
| `bcp src dest` | copy with a loading bar |
| `bmv src dest` | move with a loading bar |
| `bdl url [file]` | download with a loading bar |
| `bextract file [dest]` | extract tar or zip with a loading bar |
| `update` | update repos, aur and flatpak |
| `cleanup` | remove orphans and old cache |
| `mkcd dir` | make a folder and go there |
| `removeline file line` | delete an exact line from a file |

## folders

```
setup.sh                 start here
setup.fish               copies and links everything
examples/                template for new programs
mignit/bin/              the mignit command
mignit/functions/        one function per file
mignit/programs/         one program per file
mignit/config/fish/      abbrs and path
```

new function? drop a file on `functions/` with the same name as the function and run `./setup.sh`. don't repeat it anywhere else, fish finds it.

same for a new install method: `functions/mg_install_<method>.fish`.

## removing it

```bash
rm ~/.local/bin/mignit ~/.config/fish/conf.d/mignit.fish
rm -rf ~/.local/share/mignit
chsh -s /bin/bash
```

the programs you installed stay.

## license

MIT. do whatever you want, just keep the credit.