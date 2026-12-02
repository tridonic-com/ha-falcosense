# Tridonic FalcoSENSE

Instructions on how to integrate Tridonic FalcoSENSE occupancy sensors with Home Assistant.

- **Category**: Binary sensor, Presence detection, Sensor
- **IoT class**: Local Push
- **Integration type**: Device
- **Quality scale**: Platinum
- **Platforms**: `binary_sensor`, `camera`, `diagnostics`, `sensor`

The **Tridonic FalcoSENSE** integration connects Home Assistant to a [FalcoSENSE](https://www.tridonic.com/de/int/product/32878) sensor from [Tridonic](https://www.tridonic.com/).

FalcoSENSE is a ceiling-mounted sensor that counts people and measures how spaces are used. Depending on how it is commissioned, it reports people crossing counting lines, the number of people present in areas, how long areas are occupied, and queue occupancy and waiting times. The integration reads this data directly from the sensor over its local API, so no cloud account is required.

Typical use cases include:

- Showing live occupancy of meeting rooms, shops, or waiting areas on a dashboard.
- Triggering automations when an area becomes occupied or exceeds a threshold, for example switching on lights or ventilation.
- Sending a notification when a counting line or area reports an alert.
- Logging footfall and dwell-time statistics over time for reporting.

## Supported devices

The following devices are supported:

- Tridonic FalcoSENSE (firmware 2.0.x)

The integration automatically detects the counting lines, areas, and queues that are commissioned on the sensor and creates entities for each of them.

## Prerequisites

The sensor is configured through its own local web dashboard. Before adding it to Home Assistant:

1. Make sure the sensor is set up, connected to your network, and commissioned with at least one line, area, or queue. Refer to the FalcoSENSE user manual for the commissioning steps.
2. Note the sensor's IP address or hostname.
3. Sign in to the sensor's dashboard as an administrator.
4. Enable the MQTT endpoint. The MQTT interface is disabled by default.
5. Generate an API token and copy it. The same token is used for both the REST and MQTT interfaces.

## Configuration

To add this integration, go to **Settings > Devices & Services**, select **Add
Integration**, and choose **FalcoSENSE** (under the Tridonic brand).

Configuration fields:

- **Host** — The IP address or hostname of your FalcoSENSE sensor. For example, `192.168.1.20`.
- **API token** — The API token generated in the FalcoSENSE dashboard.

The sensor uses a self-signed certificate for its local API. Home Assistant connects over an encrypted connection without verifying the certificate.

### Configuration options

The integration provides the following options, which you can change from the integration's **Configure** button:

- **Overlay areas and lines on the camera** — When enabled, the commissioned areas and counting lines are drawn on top of the debug camera image. Enabled by default.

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

## Tridonic FalcoSENSE automation examples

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

- The integration reports the data exposed by the sensor. It does not configure the sensor. Commissioning of lines, areas, and queues, as well as alert thresholds and the daily reset time, is done in the FalcoSENSE dashboard.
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
