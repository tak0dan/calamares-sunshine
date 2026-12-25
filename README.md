[English](README.md) | [Українська](README.uk.md) | [Español](README.es.md) | [Français](README.fr.md)

# calamares-sunshine

[Calamares](https://calamares.io) 3.4.2 with the patches and modules of [Sunshine OS](https://github.com/tak0dan/SunshineOS).
It replaces `calamares` (`provides=calamares`, `conflicts=calamares`), so install it only when you want these changes.

Patches (`patches/`): partition legend uses the theme's text colour, the swap page gets the size of the root partition, the "erase disk" filesystem box shows the real default, pages scroll and the window never grows past the screen (the Install button stays reachable on small screens), and partition-choice buttons reserve their layout space only after the buttons exist. The last change avoids a null-pointer crash during partition-module startup.
Modules (`modules/`): `sunshinestars` (star-map picker), `sunshineappsview` (Sun/Moon-aware software bundles), `sunshinedbpass`, and `sunshineswap`; the upgrade page comes from `sunshine-upgrade`. After Users, the flow offers Starmap, a required primary desktop, optional additional desktops/window managers, and then software. Starmap reads the separate `install-methods.json` installed by `sunshine-starmap`; the Stable/Beta/Alpha/Preview slider filters by maturity, and the online toggle filters by declared install capabilities. Desktop and software defaults come from the selected Sun and Moons. Eirwen's Nix app choices are saved for its Nix installer and never sent to Arch package operations.

Calamares is GPL-3.0-or-later; so are these files. Version tags look like `v3.4.2-14` (upstream version, package release).
Package: `calamares` in the Sunshine OS repository, built from the PKGBUILD in this repository (tag `v<pkgver>-<pkgrel>`).

The Starmap filter test runs the real Qt page offscreen and checks that changing stability or installation mode preserves Moon and option ticks while disabling Next for a filtered Sun. It also checks that missing `install-methods.json` data fails closed: `tests/run-starmap-filter-ui.sh`.
