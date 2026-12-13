# What is PostgSail?

*Navigate. Track. Share.*

PostgSail is an open-source logbook and monitoring platform for boats. It reads
telemetry from a [Signal K](https://signalk.org) server on board and turns it
into a logbook of voyages, stays and moorages automatically — you never start or
stop a trip by hand.

It runs two ways from the same code: a [hosted instance](https://iot.openplotter.cloud/),
free for personal use with a single vessel, or self-hosted on your own hardware
with no feature held back. The licence is Apache 2.0.

## Ask your boat a question

PostgSail ships an [MCP server](mcp.md), so an AI assistant can query your
vessel's own data in plain language. Connect Claude, Mistral's LeChat or any
other MCP client to `https://mcp.openplotter.cloud/mcp` with your token and ask:

- *Summarize my last trip.*
- *Provide a daily briefing of Bromera's systems.*
- *How many engine hours?*
- *Create a synopsis of our travels so far.*

Access is read-only and scoped to your own boat by your token. If you opt into
public data sharing, the assistant can also search what other sailors have
shared, anonymously:

- *Has anyone sailed from Gothenburg to Stockholm?*
- *What are the anchor moorages in Sardinia?*
- *Find trips through the Skagerrak.*

As far as we know, PostgSail is the only marine logbook that an AI agent can
query directly. Every other option in this space expects you to read a dashboard.

## How it works

1. A Signal K server on board collects data from NMEA 2000, NMEA 0183, Seatalk
   or any other source it supports.
2. The [`signalk-postgsail` plugin](plugin.md) sends that data to a PostgSail
   instance, buffering when you are offline and batching on low bandwidth.
3. PostgSail segments the stream into voyages, stays and moorages, enriches them
   with reverse-geocoded place names and weather, and serves them through a web
   interface, a REST API, Grafana, a Telegram bot and MCP.

The result is a data model, not just a time series: a **log** is a passage from
one place to another, a **stay** is time spent at one, and a **moorage** is a
place you have been, with every arrival and departure attached to it.

## How it compares

| | PostgSail | Saillogger | signalk-logbook | Signal K  InfluxDB  Grafana |
|---|---|---|---|---|
| Open source | Yes (Apache 2.0) | Plugin only | Yes | Yes |
| Self-hostable | Yes | No | On board only | Yes |
| Automatic voyage detection | Yes | Yes | Semi (with autostate) | No |
| Stays and moorages as entities | Yes | Yes | No | No |
| Remote access off the boat | Yes | Yes | No | If you build it |
| AI / MCP access | Yes | No | No | No |
| Your data in an open schema | PostgreSQL | No | YAML files | Time series only |
| Exports | CSV, GPX, GeoJSON, KML, PNG, MP4 | Yes | YAML | Query-dependent |

**[Saillogger](https://saillogger.com)** is the closest comparison in what it
does: an automatic logbook and monitoring service built on Signal K, with a
polished iOS app and a large user base. It is a commercial hosted product, so
you cannot run it yourself, read its code, or reach the database underneath.
Choose it if you want an app store experience and a company to call. Choose
PostgSail if you want to own the data and the deployment.

**[signalk-logbook](https://github.com/meri-imperiumi/signalk-logbook)** is a
semi-automatic logbook that runs entirely inside the Signal K server and writes
YAML files to the boat's own disk. It is excellent at what it is for — a proper
ship's log, with manual entries, sail changes and weather observations, readable
without any infrastructure. It keeps no history off the boat and has no server
side. The two are complementary: some people run both.

**[NoForeignLand](https://www.noforeignland.com)** is a cruising community map
rather than a logbook: places, reviews and where your friends are. PostgSail can
publish your positions to it, so this is not an either/or.

**Rolling your own** with Signal K, InfluxDB and Grafana gives you dashboards
and raw history quickly, and is the right answer if that is all you need. What
it does not give you is the voyage model — you will be writing the "when did
this trip start and end, and what was that anchorage called" logic yourself.
That logic is most of what PostgSail is.

## When PostgSail is the wrong choice

- **You want a phone app you tap when you leave the dock.** PostgSail assumes
  instruments and a Signal K server. If the boat has no electronics to speak of,
  a logbook app on your phone will serve you better.
- **You want chart plotting or navigation.** PostgSail records where you went;
  it does not help you decide where to go. Use OpenCPN or Freeboard-SK.
- **You want zero maintenance and no account anywhere.** Self-hosting is a real
  commitment, and the hosted instance is run by a volunteer, not a company.

## What it is built on

PostgreSQL with TimescaleDB for time series, PostGIS and MobilityDB for
trajectories, PostgREST for the API, Vue 3 for the web interface, Grafana for
dashboards, all in Docker. Most of the logic lives in SQL, which means a
self-hosted instance is fully inspectable and queryable with tools you already
know.

Source: [postgsail](https://github.com/xbgmsharp/postgsail) (backend and
schema), [signalk-postgsail](https://github.com/xbgmsharp/signalk-postgsail)
(the plugin), [postgsail-mcp-server](https://github.com/xbgmsharp/postgsail-mcp-server)
(MCP).

## Next steps

- [Getting started](user/getting-started.md) — create an account and connect a boat
- [Signal K plugin](plugin.md) — install and configure the data feed
- [AI assistant (MCP)](mcp.md) — connect an LLM to your vessel data
- [Deployment](deployment.md) — run your own instance
