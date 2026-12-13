# Windy weather station

PostgSail can publish your boat's weather observations to [Windy.com](https://www.windy.com)
as a personal weather station. Boats report from places with no other station
for miles, so a handful of observations from open water improves forecasts for
everyone around you.

## Requirements

**Public profile.** The Windy option appears once your profile is public.

**At least one weather reading.** Your boat needs to send a position and *one*
of the readings below. Whatever it measures is published and the rest is left
out, so a boat with nothing but a barometer, or nothing but an anemometer,
makes a perfectly good station.

| Reading | SignalK path | Unit |
|---|---|---|
| Wind speed | `environment.wind.speedTrue` | m/s |
| Wind direction | `environment.wind.directionTrue` | radians, true |
| Outside temperature | `environment.outside.temperature` | Kelvin |
| Humidity | `environment.outside.relativeHumidity` | ratio (0–1) |
| Barometric pressure | `environment.outside.pressure` | Pa |

Send SI units as the SignalK specification defines them; PostgSail converts to
what Windy expects.

To see which paths your boat actually sends, use **Monitoring → Metrics** in the
web app.

### If your boat uses different paths

PostgSail looks for each reading in three places, in order: a short key
(`temperature.outside`, `pressure.outside`, `humidity.outside`, `wind.speed`,
`wind.direction`), then a path you nominate yourself, then the standard path
from the table above.

To nominate your own, set these in your vessel configuration:

| Setting | Replaces |
|---|---|
| `outsideTemperatureKey` | `environment.outside.temperature` |
| `outsidePressureKey` | `environment.outside.pressure` |
| `outsideHumidityKey` | `environment.outside.relativeHumidity` |
| `windSpeedKey` | `environment.wind.speedTrue` |
| `windDirectionKey` | `environment.wind.directionTrue` |

This is the fix if **Monitoring → Metrics** shows a reading your station is not
publishing — the data is arriving under a name PostgSail does not recognise.

## True wind, not apparent

Windy wants the wind over the ground, which is what a station ashore would
measure. Your masthead measures apparent wind: the vector sum of the true wind
and your own movement. They are the same only when the boat is stationary.

Set your sources to `environment.wind.speedTrue` and
`environment.wind.directionTrue`. Most NMEA networks do not supply true wind;
the SignalK derived-data plugin calculates it from apparent wind, heading and
speed.

If only apparent wind speed is available PostgSail will fall back to it, but the
figure will be wrong whenever you are moving, so configuring true wind is worth
the few minutes it takes. There is no fallback for apparent wind *angle*, so a
boat sending only apparent wind publishes a speed and no direction.

## Turn it on

1. Open **Profile** from the user menu, go to the **Sharing** tab, and enable
   **Public Profile**.
2. Enable the option to publish observations to Windy.
3. PostgSail registers the station within a few minutes, and emails you when it
   is done.
4. Windy then takes a short while to bring the new station online, and discards
   anything sent before it is live. PostgSail waits that out, so your first
   observations appear roughly a quarter of an hour after the email.

## What gets published

An observation every five minutes, carrying whichever of the five readings your
boat sent during those five minutes: wind as the average and gust as the peak,
the rest averaged.

Windy accepts one observation per station per five minutes and will not accept
anything more than two hours old. If your boat is offline for a while, the
observations recorded during the gap are published when you come back, oldest
first, as far back as that two-hour limit allows. Anything older is dropped
rather than published as though it were current — nobody navigating by that map
should see a stale reading with your boat's name on it.

## If nothing appears on Windy

- **Check Monitoring → Metrics** for the paths in the table above. No weather
  reading means no station — a position on its own is not enough.
- **A reading is there but not published?** It is arriving under a path
  PostgSail does not recognise. Nominate it with the configuration keys above.
- **Wind speed but no direction?** Your boat is sending apparent wind. See
  *True wind, not apparent*.
- **Just turned it on?** Give it twenty minutes or so. Windy discards
  observations sent before a new station is live and PostgSail waits that out.

## If we turn it off

If your boat reports for a week with no publishable reading at all, PostgSail
emails you and switches the Windy option off, rather than retrying forever
without telling you. Nothing is lost: fix the reading, switch it back on, and
the station is registered as usual.

If another of your boats is publishing happily, the option stays on — one boat
without sensors does not switch Windy off for the rest of your fleet.

## Your station is public

A Windy station is public by design. Your boat name and position appear on the
Windy map, which is the point: you are filling a gap where there is no other
station. Treat it as a public position, separate from your other sharing
settings.

It stays off until you turn it on.

## See also

- [SignalK vessel specification](https://signalk.org/specification/1.7.0/doc/vesselsBranch.html)
- [Windy Stations](https://stations.windy.com/stations)