<div align="center">
<a href="https://www.tridonic.com/de/int/product/32878"><img alt="Tridonic falcoSENSE Logo" src="https://raw.githubusercontent.com/tridonic-com/ha-falcosense/main/icon.png" width=128></a>
</div>
</center>

# Tridonic falcoSENSE

[![HACS](https://github.com/tridonic-com/ha-falcosense/actions/workflows/hacs.yml/badge.svg)](https://github.com/tridonic-com/ha-falcosense/actions/workflows/hacs.yml)
[![Hassfest](https://github.com/tridonic-com/ha-falcosense/actions/workflows/hassfest.yml/badge.svg)](https://github.com/tridonic-com/ha-falcosense/actions/workflows/hassfest.yml)
[![Release](https://img.shields.io/github/v/release/tridonic-com/ha-falcosense?sort=semver)](https://github.com/tridonic-com/ha-falcosense/releases)
[![HACS Custom](https://img.shields.io/badge/HACS-Custom-41BDF5.svg)](https://github.com/tridonic-com/ha-falcosense#readme)
[![License](https://img.shields.io/github/license/tridonic-com/ha-falcosense)](LICENSE)

Distribution of the **Tridonic falcoSENSE** Home Assistant integration through
the Home Assistant marketplace. It integrates the
[Tridonic falcoSENSE](https://www.tridonic.com/de/int/product/32878)
people-counting / occupancy sensor over its local REST and MQTT APIs.

falcoSENSE is a ceiling-mounted sensor that counts people and measures how spaces
are used. Depending on how it is commissioned, it reports people crossing
counting lines, the number of people present in areas, how long areas are
occupied, and queue occupancy and waiting times. The integration reads this data
directly from the sensor over its local API, so no cloud account is required.

Typical use cases include:

- Showing live occupancy of meeting rooms, shops, or waiting areas on a dashboard.
- Triggering automations when an area becomes occupied or exceeds a threshold, for example switching on lights or ventilation.
- Sending a notification when a counting line or area reports an alert.
- Logging footfall and dwell-time statistics over time for reporting.

## Supported devices

The following devices are supported:

- Tridonic falcoSENSE (firmware 2.0.x)

The integration automatically detects the counting lines, areas, and queues that
are commissioned on the sensor and creates entities for each of them.

## Requirements

- A running Home Assistant instance (OS, Container, or Supervised recommended).
- The Home Assistant Marketplace ([HACS](https://hacs.xyz)), available under
  **Settings > Marketplace**.
- A commissioned falcoSENSE sensor on your network with the MQTT endpoint enabled
  and an API token generated in its dashboard (see [Prerequisites](#prerequisites)).

## Prerequisites

The sensor is configured through its own local web dashboard. Before adding it to
Home Assistant:

1. Make sure the sensor is set up, connected to your network, and commissioned with at least one line, area, or queue. Refer to the falcoSENSE user manual for the commissioning steps.
2. Note the sensor's IP address or hostname.
3. Sign in to the sensor's dashboard as an administrator.
4. Enable the MQTT endpoint. The MQTT interface is disabled by default.
5. Generate an API token and copy it. The same token is used for both the REST and MQTT interfaces.

## Install

This integration is available in the Home Assistant Marketplace
(**Settings > Marketplace**).

1. In **Settings > Marketplace**, search for **Tridonic falcoSENSE**, install
   it, then **restart Home Assistant**.
2. Go to **Settings → Devices & Services → Add integration**, search for
   **falcoSENSE** (under the Tridonic brand), and enter the sensor's host and
   API token.

If it does not appear yet, add it as a custom repository as a fallback — in
**Settings > Marketplace**, open the three-dot menu → **Custom repositories**,
add this repository's URL with category **Integration** (or use the button
below), then install as above:

[![Open your Home Assistant instance and open a repository inside the Home Assistant Community Store.](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=tridonic-com&repository=ha-falcosense&category=integration)

## Configuration

To add this integration, go to **Settings > Devices & Services**, select **Add
Integration**, and choose **falcoSENSE** (under the Tridonic brand).

Configuration fields:

- **Host** — The IP address or hostname of your falcoSENSE sensor. For example, `192.168.1.20`.
- **API token** — The API token generated in the falcoSENSE dashboard.

The sensor uses a self-signed certificate for its local API. Home Assistant connects over an encrypted connection without verifying the certificate.

### Configuration options

The integration provides the following options, which you can change from the integration's **Configure** button:

- **Overlay areas and lines on the camera** — When enabled, the commissioned areas and counting lines are drawn on top of the debug camera image. Enabled by default.

## Step-by-step setup

This walkthrough installs the integration, connects the sensor, and verifies the
live entities. The screenshots were taken with Home Assistant 2026.11.3 and
Tridonic falcoSENSE 0.1.7.

### 1. Install from the Marketplace

Go to **Settings > Marketplace**, search for **falco**, open **Tridonic
falcoSENSE**, and select **Install**. Restart Home Assistant when prompted.

![The Tridonic falcoSENSE integration in the Home Assistant Marketplace](docs/images/falcosense-install-marketplace.png)

### 2. Create an API token

In the falcoSENSE dashboard, open **Configuration / Settings** and create an API
access token under **Access Tokens** by selecting **New Token**. Copy the token
and keep it private — the same token is used for both the REST and MQTT
interfaces.

![Creating a new access token in the falcoSENSE dashboard](docs/images/falcosense-create-token.png)

### 3. Add the integration

Go to **Settings > Devices & services > Add integration** and choose
**falcoSENSE**.

### 4. Enter the connection data

Enter the falcoSENSE host or IP address and the access token you generated, then
select **Submit**. For example, `172.23.40.65`.

![Entering the falcoSENSE host and access token](docs/images/falcosense-connection.png)

### 5. Name and assign

Home Assistant creates the sensor, line, and area devices automatically. You can
rename the devices and assign them to areas, or select **Skip** to continue
without extra details. Select **Finish** when you are done.

![Naming the falcoSENSE devices and assigning them to areas](docs/images/falcosense-name-assign.png)

### 6. Verify the result

Open **Settings > Devices & services > falcoSENSE** and confirm that the sensor,
line, and area devices and their entities are available.

![The falcoSENSE devices and their entities in Home Assistant](docs/images/falcosense-devices.png)

Each area device exposes live occupancy and dwell-time data. For example, an area
shows the current number of people present and the accumulated occupied time.

![An area device showing live occupancy and minutes-occupied entities](docs/images/falcosense-area-tile.png)

### 7. Create a dashboard

Go to **Settings > Dashboards > Add dashboard** and add cards for the entities
you want to watch. Tile cards work well for live values, and a History Graph card
shows occupancy trends over time.

![Adding falcoSENSE entities to a dashboard](docs/images/falcosense-add-dashboard.png)

Recommended entities for a dashboard:

| Entity | Purpose |
| --- | --- |
| **Occupancy** | Current number of people in the area |
| **People per minute** | Current movement rate |
| **Mean dwell time** | Average time people remain in the area |
| **Minutes occupied** | Accumulated occupied time |
| **Debug camera** | Optional live view, once the debug camera is enabled |

![A falcoSENSE dashboard with live values and occupancy trends](docs/images/falcosense-dashboard.png)

## Supported functionality

The integration creates a device for the sensor and a sub-device for each commissioned line, area, and queue. The following entities are provided, depending on what is commissioned.

### Sensors

- **People in** / **People out**
  - **Description**: Number of people that crossed a counting line in each direction since the daily reset.
  - **Available for**: each counting line.
- **Occupancy**
  - **Description**: Number of people currently detected in an area or queue.
  - **Available for**: each area and queue.
- **People per minute**
  - **Description**: Number of people detected in an area or queue during the last minute.
  - **Available for**: each area and queue.
- **Minutes occupied**
  - **Description**: Total time an area was occupied since the daily reset.
  - **Available for**: each area.
- **Mean dwell time**
  - **Description**: Average time people spent in an area.
  - **Available for**: each area.
- **Average waiting time**
  - **Description**: Average time a person waited in a queue.
  - **Available for**: each queue.
- **Mean queue time**
  - **Description**: Average occupancy time of a queue.
  - **Available for**: each queue.
- **Uptime**
  - **Description**: Time since the sensor last started. This entity is a diagnostic entity.
  - **Available for**: the sensor.
- **Time zone** and **Daily reset time**
  - **Description**: The time zone configured on the sensor and the time of day its daily counters reset. These are diagnostic entities.
  - **Available for**: the sensor.

### Binary sensors

- **Occupancy alert**, **Dwell time alert**, and **Average dwell time alert**
  - **Description**: Indicate that an area exceeded its configured threshold. These are diagnostic entities.
  - **Available for**: each area.
- **Inbound alert** and **Outbound alert**
  - **Description**: Indicate that a counting line exceeded its configured threshold. These are diagnostic entities.
  - **Available for**: each counting line.
- **Running**
  - **Description**: Indicates whether the sensor's analytics are running. This entity is a diagnostic entity.
  - **Available for**: the sensor.

### Camera

- **Debug camera**
  - **Description**: The sensor's debug view, showing the monitored scene. The commissioned areas and counting lines can be drawn on top of the image (see configuration options). Because this view can show people, this entity is disabled by default. Enable it manually if you want to use it.
  - **Available for**: the sensor.

The counters reported since the daily reset are reset once every 24 hours, at the reset time configured on the sensor.

## Tridonic falcoSENSE automation examples

### Automation: Notify when an area becomes crowded

The area alert indicates when an area exceeds the occupancy threshold configured on the sensor. You can use it to send a notification.

- **Trigger**: When the `Area 1 occupancy alert` binary sensor is turned on
- **Action**: Send a notification message
  - **Target**: My Device (`notify.my_device`)

<details>
<summary>YAML example for notifying when an area becomes crowded</summary>

```yaml
alias: "Notify when Area 1 becomes crowded"
triggers:
  - trigger: state
    entity_id: binary_sensor.area_1_occupancy_alert
    to: "on"
actions:
  - action: notify.send_message
    target:
      entity_id: notify.my_device
    data:
      message: >
        Area 1 is above its occupancy threshold.
```

</details>

### Automation: Switch on the lights when an area becomes occupied

The area occupancy sensor reports how many people are currently in an area. You
can use it to switch on the lights when someone enters.

- **Trigger**: When `Area 1 occupancy` is above `0`
- **Action**: Turn on light
  - **Target**: Office (`light.office`)

<details>
<summary>YAML example for switching on the lights when an area becomes occupied</summary>

```yaml
alias: "Lights on when Area 1 is occupied"
triggers:
  - trigger: numeric_state
    entity_id: sensor.area_1_occupancy
    above: 0
actions:
  - action: light.turn_on
    target:
      entity_id: light.office
```

</details>

## Data updates

The integration receives pushed updates from the sensor over MQTT, so entity states update as soon as the sensor reports new values. When the integration starts, it also reads an initial snapshot over the sensor's REST API.

## Known limitations

- The integration reports the data exposed by the sensor. It does not configure the sensor. Commissioning of lines, areas, and queues, as well as alert thresholds and the daily reset time, is done in the falcoSENSE dashboard.
- Lines, areas, and queues are detected when the integration is set up. After you change the commissioning on the sensor, reload the integration to pick up the changes.

## Troubleshooting

### Can't set up the sensor — "Failed to connect"

When trying to set up the integration, the form shows that the sensor cannot be reached.

**Description**: Home Assistant cannot reach the sensor's local API, or the API token is not accepted.

**Resolution**:

1. Make sure the sensor is powered on and reachable on your network at the host you entered.
2. Make sure the MQTT endpoint is enabled in the sensor's dashboard.
3. Make sure the API token is still valid and was copied correctly. Generate a new token in the dashboard if needed.

## Removing the integration

This integration follows standard integration removal. No extra steps are
required: delete it from **Settings > Devices & Services**.

## Libraries

This integration talks to the sensor through the
[`falcosense`](https://github.com/tridonic-com/falcosense) library.
