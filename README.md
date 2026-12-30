# themes

Read the manual:
[tuatara-editor.github.io/tuatara-themes](https://tuatara-editor.github.io/tuatara-themes/).

Popular colour themes for Tuatara, each a dark or light version of a palette you
may know from other editors: Catppuccin, Dracula, Nord, One Dark, Solarized,
Tokyo Night, Rose Pine, Everforest, Kanagawa, Ayu and Iroaseta, the green, clay,
mono and night schemes of the mgem desktop, and the screens of old computers and
terminals: the Commodore 64 and 128, the Amiga 500 and 1200, the Atari ST, the
ZX Spectrum, the IBM 3270, the DEC VT52 and RISC OS. Thirty-five themes in all.
One of the Tuatara project's packages, not part of the editor.

Every theme colours the same faces as Tuatara's own `ao-dark`, and is checked
for contrast. The manual lists the theme names, says what a theme covers and
how the contrast is checked, gives the repository and commit each palette was
read from, and says how to pair a light and a dark theme.

<picture>
  <source media="(prefers-color-scheme: light)" srcset="media/themes-light.gif">
  <img alt="A Python file shown in four themes, two dark and two light, chosen with load-theme, then switched between a light and a dark theme." src="media/themes.gif">
</picture>

## What it needs

- Tuatara 0.90.60 or later.
- No other program.

## Installing it, step by step

1. **Trust the key that signs the package.** The package is signed, and Tuatara
   takes it only when the key is in your keyring. This is done once for all
   Tuatara-Editor packages. In a terminal, on the machine or in the container
   where Tuatara runs, fetch the key and look at it:

   ```sh
   curl -fsS https://github.com/YardQuit.gpg -o ~/yardquit.asc
   gpg --show-keys ~/yardquit.asc
   ```

   The fingerprint it shows must be this one, which gpg prints without the
   spaces:

   ```text
   9938 B239 826B 8623 8AF8 FCD8 174D 492D DF3F 6B9D
   ```

   If it is another, stop. If it is this one, import the key:

   ```sh
   gpg --import ~/yardquit.asc
   ```

   If Tuatara has already refused the package for want of the key, run
   `M-x package-update` after the import.
2. **Open your init file**: in Tuatara press `C-x C-f`, type
   `~/.config/tuatara/init.lisp` and press `RET`.
3. **Add these lines** to it:

   ```lisp
   (load-package "themes" :source "https://github.com/Tuatara-Editor/tuatara-themes")
   (load-theme 'catppuccin-mocha)
   ```

4. **Save** with `C-x C-s`, **quit** with `C-x C-c`, and **start Tuatara
   again**. Answer `y` when it asks whether to load themes; it asks once.
5. **Check it**: the window and the mode line are in the theme's colours.

## On a machine without internet

Tuatara compiles the package itself, so only fetching it needs the internet.
On a machine with internet:

```sh
git clone https://github.com/Tuatara-Editor/tuatara-themes
git -C tuatara-themes verify-commit HEAD
```

The second command checks who signed the last commit. It needs the key from the
installing steps in the keyring of this machine too. Copy `~/yardquit.asc` along
with the directory, to check it on the other machine the same way.

Copy the directory to the other machine, for instance to
`~/tuatara-packages/tuatara-themes`, and name it in the init file:

```lisp
(load-package "themes" :source "~/tuatara-packages/tuatara-themes")
```

Carrying over the compiled files as well, so the other machine skips the
compiling, is in Tuatara's manual, under Packages, "On a machine without
internet".

## Credits

The colours of each theme are those its project publishes, under the MIT
licence; the notices are in [NOTICE](NOTICE) and the repositories and commits
are in the manual. Iroaseta and the mgem themes are by the author of this
package. The colours of the old machines are worked out for this package from
the machines themselves, the Commodore ones from the signal of the video chip,
as Philip "Pepto" Timmermann measured it; the manual gives the sums.

## Licence

GPL-3.0-or-later; see `LICENSE` at the top of this repository. The colours are
their projects', under the licences in `NOTICE`.

## Working on it

```sh
tools/test.sh
```

runs its tests against a Tuatara source tree: `../tuatara` beside this
repository, or `../../tuatara` beside the directory it is in, unless
`TUATARA_SOURCE` names another. The tests load every theme, check that it sets
every role `ao-dark` sets with a valid colour and reads well, and that no
colour is written outside the theme definitions. How a package is laid out and
which of Tuatara's names it may use are in Tuatara's
[HACKING.org](https://github.com/Tuatara-Editor/tuatara/blob/main/HACKING.org);
bug reports, ideas and how changes are made in
[CONTRIBUTING.md](CONTRIBUTING.md). The manual's source is in `doc/manual/`;
`tools/manual-html.sh` in a Tuatara tree, given this repository's directory,
makes its pages.
