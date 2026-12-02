<img src="https://raw.githubusercontent.com/tridonic-com/ha-falcosense/main/icon.png" alt="Tridonic FalcoSENSE" width="128" align="right" />

# Tridonic FalcoSENSE

[![HACS](https://github.com/tridonic-com/ha-falcosense/actions/workflows/hacs.yml/badge.svg)](https://github.com/tridonic-com/ha-falcosense/actions/workflows/hacs.yml)
[![Hassfest](https://github.com/tridonic-com/ha-falcosense/actions/workflows/hassfest.yml/badge.svg)](https://github.com/tridonic-com/ha-falcosense/actions/workflows/hassfest.yml)
[![Release](https://img.shields.io/github/v/release/tridonic-com/ha-falcosense?sort=semver)](https://github.com/tridonic-com/ha-falcosense/releases)
[![HACS Custom](https://img.shields.io/badge/HACS-Custom-41BDF5.svg)](https://github.com/tridonic-com/ha-falcosense#readme)
[![License](https://img.shields.io/github/license/tridonic-com/ha-falcosense)](LICENSE)

Pre-release distribution of the **Tridonic FalcoSENSE** Home Assistant
integration for early testers, before it is available in Home Assistant core. It
integrates the [Tridonic FalcoSENSE](https://www.tridonic.com/de/int/product/32878)
people-counting / occupancy sensor over its local REST and MQTT APIs.

> This is a temporary channel. Once the integration ships in Home Assistant core,
> install it from there and remove this custom repository.

## Documentation

For the full user guide — supported devices, configuration, entities, automation
examples, and troubleshooting — see **[docs/falcosense.md](docs/falcosense.md)**.

## Requirements

- A running Home Assistant instance (OS, Container, or Supervised recommended).
- The Home Assistant Marketplace ([HACS](https://hacs.xyz)), available under
  **Settings > Marketplace**.
- A commissioned FalcoSENSE sensor on your network with the MQTT endpoint enabled
  and an API token generated in its dashboard.

## Install

This integration is available in the Home Assistant Marketplace
(**Settings > Marketplace**).

1. In **Settings > Marketplace**, search for **Tridonic FalcoSENSE**, install
   it, then **restart Home Assistant**.
2. Go to **Settings → Devices & Services → Add integration**, search for
   **FalcoSENSE** (under the Tridonic brand), and enter the sensor's host and
   API token.

If it does not appear yet, add it as a custom repository as a fallback — in
**Settings > Marketplace**, open the three-dot menu → **Custom repositories**,
add this repository's URL with category **Integration** (or use the button
below), then install as above:

[![Open your Home Assistant instance and open a repository inside the Home Assistant Community Store.](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=tridonic-com&repository=ha-falcosense&category=integration)

## How this repo is maintained

The integration here is a copy of the core integration, kept in sync with
[`scripts/sync.py`](scripts/sync.py), which copies
`homeassistant/components/falcosense/` from a local Home Assistant core checkout
and applies the changes a HACS custom integration needs: it adds a `version`
field, points `documentation` and `issue_tracker` at this GitHub repo, drops the
`Pillow` requirement (Home Assistant ships it), and adds the manifest
`categories`. The `falcosense` library is pinned from PyPI and copied verbatim.
Re-run it after any change in core and cut a matching release tag.
