# JLCPCB 4L 1oz: JLC04161H-7628

KiCad template for JLCPCB's 4-layer stackup [JLC04161H-7628](https://jlcpcb.com/impedance): 1oz outer / 0.5oz inner copper, 1.6 mm, with JLCPCB's minimum design rules.

## Key Features

* Fixed **4-layer stackup JLC04161H-7628**: total 1.6166 mm
* Board setup constraints set to JLCPCB's minimum thresholds
* Custom DRC rules (`.kicad_dru`) for tracks, vias, holes, annular ring and pad clearances
* Silkscreen and copper text defaults that pass fab tolerances
* `Default` net class sized for JLCPCB's standard process

## Stackup: JLC04161H-7628

| Layer        | Material   | Thickness | εr  |
| ------------ | ---------- | --------- | --- |
| Top mask     | Liquid ink | 0.0152 mm | 3.8 |
| Top Cu       | Cu         | 0.035 mm  |     |
| Prepreg 7628 | FR4        | 0.2104 mm | 4.4 |
| In1 Cu       | Cu         | 0.0152 mm |     |
| Core         | FR4        | 1.065 mm  | 4.6 |
| In2 Cu       | Cu         | 0.0152 mm |     |
| Prepreg 7628 | FR4        | 0.2104 mm | 4.4 |
| Bottom Cu    | Cu         | 0.035 mm  |     |
| Bottom mask  | Liquid ink | 0.0152 mm | 3.8 |

**Total thickness**: 1.6166 mm

Dielectric constants and mask coating are from [JLCPCB's impedance control stackups](https://jlcpcb.com/impedance), so KiCad's impedance calculations match JLCPCB's.

## Board Setup Constraints

| Parameter                   | Value   |
| --------------------------- | ------- |
| Minimum clearance           | 0.1 mm  |
| Minimum track width         | 0.1 mm  |
| Minimum connection width    | 0.1 mm  |
| Minimum annular width       | 0.05 mm |
| Minimum via diameter        | 0.25 mm |
| Copper to hole clearance    | 0.2 mm  |
| Copper to edge clearance    | 0.2 mm  |
| Minimum through hole        | 0.15 mm |
| Hole to hole clearance      | 0.2 mm  |
| uVia diameter               | 0.25 mm |
| uVia hole size              | 0.15 mm |
| Silkscreen to item          | 0.15 mm |
| Minimum text height         | 1 mm    |
| Minimum text thickness      | 0.15 mm |

## Custom DRC Rules

| Rule                                   | Value                |
| -------------------------------------- | -------------------- |
| Track width / spacing (outer)          | 0.1 mm               |
| Track width / spacing (inner)          | 0.09 mm              |
| Trace to outline                       | 0.2 mm               |
| Drill hole size                        | 0.15 mm - 6.3 mm     |
| Via hole / diameter                    | 0.15 mm / 0.25 mm    |
| Non-plated hole minimum                | 0.5 mm               |
| Castellated hole minimum               | 0.5 mm               |
| PTH annular ring                       | 0.15 mm              |
| Hole to hole (different nets)          | 0.2 mm               |
| Via to track (hole clearance)          | 0.2 mm               |
| Via to via, same net (hole to hole)    | 0.2 mm               |
| SMD pad to pad (different nets)        | 0.15 mm              |
| NPTH to track                          | 0.2 mm               |
| PTH to track                           | 0.28 mm              |
| Pad to track                           | 0.1 mm               |
| Pad hole to pad hole                   | 0.45 mm              |

## Net Classes: `Default`

| Property       | Value   |
| -------------- | ------- |
| Clearance      | 0.2 mm  |
| Track width    | 0.15 mm |
| Via size       | 0.5 mm  |
| Via hole       | 0.2 mm  |
| uVia size      | 0.25 mm |
| uVia hole      | 0.15 mm |
| DiffPair width | 0.15 mm |
| DiffPair gap   | 0.15 mm |

## Text & Graphics Defaults

| Layer  | Line Thickness | Text Height | Text Width | Text Thickness |
| ------ | -------------- | ----------- | ---------- | -------------- |
| Silk   | 0.15 mm        | 1 mm        | 1 mm       | 0.15 mm        |
| Copper | 0.2 mm         | 1.5 mm      | 1.5 mm     | 0.3 mm         |

## Notes

* No surface finish, mask or stencil settings are enforced; set them at Gerber export.
* Rules use JLCPCB's absolute minimums; the drill and via limits may add cost at JLCPCB (e.g. vias under 0.45 mm).
