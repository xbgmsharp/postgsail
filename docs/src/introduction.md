
<p align="center">
  <a href="https://github.com/xbgmsharp/postgsail">
    <img src="https://iot.openplotter.cloud/android-chrome-192x192.png" alt="Logo">
  </a>
<br/>
<strong>PostgSail: Navigate. Track. Share.</strong>
<br/>
<video controls>
  <source src="https://github.com/xbgmsharp/signalk-postgsail/assets/1498985/b2669c39-11ad-4a50-9f91-9397f9057ee8" type="video/mp4">
</video>
</p>

---

<p align="center">
  <a href="#about-the-project">View Demo</a>
  .
  <a href="https://github.com/xbgmsharp/postgsail/issues">Report Bug</a>
  .
  <a href="https://github.com/xbgmsharp/postgsail/issues">Request Feature</a>
  .
  <a href="https://xbgmsharp.github.io/postgsail/">Website</a>
  .
  <a href="https://github.com/sponsors/xbgmsharp">Sponsors</a>
  .
  <a href="https://discord.gg/uuZrwz4dCS">Discord</a>
  .
  <a href="https://deepwiki.com/xbgmsharp/postgsail/">DeepWiki</a>    
</p>

[![release](https://img.shields.io/github/release/xbgmsharp/postgsail?include_prereleases=&sort=semver&color=blue)](https://github.com/xbgmsharp/postgsail/releases/latest)
[![License](https://img.shields.io/github/license/xbgmsharp/postgsail)](#license)
[![issues - postgsail](https://img.shields.io/github/issues/xbgmsharp/postgsail)](https://github.com/xbgmsharp/postgsail/issues)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](http://makeapullrequest.com)
![Contributors](https://img.shields.io/github/contributors/xbgmsharp/postgsail?color=dark-green) 
[![GitHub Repo stars](https://img.shields.io/github/stars/xbgmsharp/postgsail?style=social)](https://github.com/xbgmsharp/postgsail/stargazers)
[![Ask DeepWiki](https://deepwiki.com/badge.svg)](https://deepwiki.com/xbgmsharp/postgsail)
[![Sponsors](https://img.shields.io/github/sponsors/xbgmsharp?logo=github&color=blue)](https://github/sponsors/xbgmsharp)


[![Test services db, api](https://github.com/xbgmsharp/postgsail/actions/workflows/db-test.yml/badge.svg)](https://github.com/xbgmsharp/postgsail/actions/workflows/db-test.yml)
[![Test services db, api, web](https://github.com/xbgmsharp/postgsail/actions/workflows/frontend-test.yml/badge.svg)](https://github.com/xbgmsharp/postgsail/actions/workflows/frontend-test.yml)
[![Test services db, grafana](https://github.com/xbgmsharp/postgsail/actions/workflows/grafana-test.yml/badge.svg)](https://github.com/xbgmsharp/postgsail/actions/workflows/grafana-test.yml)

signalk-postgsail:
[![GitHub Release](https://img.shields.io/github/release/xbgmsharp/signalk-postgsail.svg?color=blue)](https://github.com/xbgmsharp/signalk-postgsail/releases/latest)

postgsail-backend:
[![GitHub Release](https://img.shields.io/github/release/xbgmsharp/postgsail.svg?color=blue)](https://github.com/xbgmsharp/postgsail/releases/latest)

postgsail-frontend:
[![GitHub Release](https://img.shields.io/github/release/xbgmsharp/vuestic-postgsail.svg?color=blue)](https://github.com/xbgmsharp/vuestic-postgsail/releases/latest)

postgsail-telegram-bot:
[![GitHub Release](https://img.shields.io/github/release/xbgmsharp/postgsail-telegram-bot.svg?color=blue)](https://github.com/xbgmsharp/postgsail-telegram-bot/releases/latest)

postgsail-mcp-server:
[![GitHub Release](https://img.shields.io/github/release/xbgmsharp/postgsail-mcp-server.svg?color=blue)](https://github.com/xbgmsharp/postgsail-mcp-server/releases/latest)

[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/8124/badge)](https://www.bestpractices.dev/projects/8124)

---

<p>
    PostgSail is an open-source maritime vessel tracking and data management system that automatically collects, processes, and analyzes vessel telemetry data from SignalK-compatible sources.
    <br/>
    PostgSail is an open-source platform designed for effortless logging and historical tracking of marine vessel activity. It automatically logs voyages covering trips, anchorages, dockings, and moorages without requiring manual intervention to start or stop logging.
    <br/>
    It's essentially a complete "digital logbook" that automatically tracks everything about your sailing adventures, from navigation to weather to vessel systems, all while providing a modern web interface for access and management.
</p>

PostgSail offers a rich set of capabilities tailored to maritime use:
*  Automatic logging of voyages with details like boat speed, heading, wind speed, etc. 
*  Create timelapse videos of trips, with or without time control. 
*  Add custom notes to logs. 
*  Export logs in various formats: CSV, GPX, GeoJSON, KML, PNG, MP4. 
*  Trip statistics and aggregations: longest voyage, time spent anchored, home ports, etc. 
*  Visualize moorages on a global map, showing incoming/outgoing voyages. 
*  Remote monitoring of metrics—position, depth, wind, temperature, battery, etc. 
*  Trend history and alert notifications (via email, PushOver, or Telegram) for conditions like low voltage or low fuel. 
*  Support for offline and low-bandwidth operation. 
*  Integration with monitoring dashboards using Grafana and related tools.
*  AI assistant integration via [Model Context Protocol (MCP)](mcp.md) for querying vessel data with LLMs.
