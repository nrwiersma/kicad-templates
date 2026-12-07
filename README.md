# KiCad Templates

A collection of KiCad project templates for the stackups I use most, with board setup constraints and custom DRC rules preset to [JLCPCB's capabilities](https://jlcpcb.com/capabilities/pcb-capabilities).

## Templates

| Template                                                                       | Layers | Copper (outer / inner) | Thickness  |
| ------------------------------------------------------------------------------ | ------ | ---------------------- | ---------- |
| [JLCPCB 2L 1oz](templates/jlcpcb-2l-1oz)                                       | 2      | 1oz                    | 1.6166 mm  |
| [JLCPCB 4L 1oz JLC04161H-3313](templates/jlcpcb-4l-1oz-jlc04161h-3313)         | 4      | 1oz / 0.5oz            | 1.5946 mm  |
| [JLCPCB 4L 1oz JLC04161H-7628](templates/jlcpcb-4l-1oz-jlc04161h-7628)         | 4      | 1oz / 0.5oz            | 1.6166 mm  |

The 4-layer stackups follow JLCPCB's [impedance control](https://jlcpcb.com/impedance) data, so KiCad's impedance calculations match JLCPCB's. Pick 3313 (thin prepreg) for tighter coupling to the reference plane, or 7628 for wider controlled-impedance traces.

Each template has its own README with the stackup, constraints and rules.

## What's Included

* Stackup matching the JLCPCB build
* Board setup constraints at JLCPCB's minimum thresholds
* Custom DRC rules (`.kicad_dru`) for tracks, vias, holes, annular ring and pad clearances
* `Default` net class, silkscreen and copper text defaults

## Installation

Requires KiCad 10.

### Plugin and Content Manager (recommended)

1. In KiCad, open **Plugin and Content Manager** and click **Manage…**.
2. Add this repository URL with **+**, then save:

   ```
   https://raw.githubusercontent.com/nrwiersma/kicad-templates/pcm/repository.json
   ```

3. Select **nrwiersma KiCad templates** in the repository list, find **KiCad template collection**, click **Install**, then **Apply Pending Changes**.
4. Restart KiCad.

### From a release file

Download `kicad-templates-<version>.zip` from the [releases](https://github.com/nrwiersma/kicad-templates/releases) page, then in the Plugin and Content Manager choose **Install from File…** and select it.

### Manually

Copy a folder from `templates/` into KiCad's user templates directory.

### Usage

Create a project via **File → New Project from Template** and pick one of the templates.

## Releasing

Publish a GitHub release with a `v`-prefixed tag (e.g. `v0.1.0`). The release workflow builds the package, attaches the zip to the release and updates the `pcm` branch that serves the repository files.

## Notes

* Rules use JLCPCB's absolute minimums; the drill and via limits may add cost at JLCPCB (e.g. vias under 0.45 mm).
* Surface finish, mask and stencil settings are not enforced; set them at Gerber export.
* JLCPCB's capabilities change; re-check them against their site before ordering.

## License

See [LICENCE](LICENCE).
