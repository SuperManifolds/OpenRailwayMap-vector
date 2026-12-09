# OpenRailwayMap in NIMBY Rails

NIMBY Rails can show real railways on its map in four ways. They're listed here from the easiest to set up to the most detailed, and each one trades how fresh and detailed the data is against what you have to install. Pick one from the table, then follow its section.

Everything here is for NIMBY Rails 1.19 and newer, where map sources and map styles live in **Map options → Sources**.

## Choosing one

| | In-game data + style mod | ORM raster tiles | ORM levels + style mod | Turnout |
| --- | --- | --- | --- | --- |
| Extra download | A Workshop mod | Nothing | A Workshop mod | The Turnout app |
| Needs a program running | No | No | No | Yes, Turnout |
| Works offline | Yes | No | No | Only areas you saved |
| How fresh the data is | Early 2026 (ships with the game) | Minutes to a day behind OpenStreetMap | Updated nightly | Updated nightly |
| Sharp at every zoom | Yes | No, it's a picture | Yes | No, it's a picture |
| Toggle parts on and off in game | Per map style | No | Each of 11 levels | Make several sources in Turnout |
| Signals, speeds, electrification | No | Yes, one style per source | No | Yes, and more |
| Underground vs elevated | Tunnel or bridge only | Tunnel or bridge only | 11 levels | Tunnel or bridge only |

If you just want to see where tracks run, start with option 1. If you want to copy real signalling or line speeds, use option 2 or 4. If you build a lot of subways and viaducts, use option 3.

## 1. In-game track data with a style mod

The game's own map already contains railway lines from OpenStreetMap. They are hidden by default. A map style mod tells the game how to draw them.

### How to set it up

1. Subscribe to one of the mods in the table below.
2. Open **Map options → Sources** and click **Default vectors**.
3. Open the **Style** tab under the source details.
4. Tick the mod. If you tick more than one, the order in the list decides which one draws on top.

### Pros

- Nothing to add or run. The data is already on your disk.
- Works offline and draws as fast as the rest of the map.
- Sharp at every zoom because the game draws the lines itself.
- Lots of styles to choose from.

### Cons

- The data is from when the game's map was built (early 2026). New lines and changes since then won't show up until the game ships a new map.
- The game's map keeps only basic railway details: track type, service tracks, tunnels and bridges. There are no signals, speeds, electrification or gauges.
- Disused, proposed and under-construction lines are not in it. Some underground platforms are missing too.

### Workshop mods for 1.19 and newer

| Mod | What it draws |
| --- | --- |
| [Show existing railways](https://steamcommunity.com/sharedfiles/filedetails/?id=3049116642) | The most used one. Tracks coloured by type (rail, narrow gauge, tram, light rail, metro) plus platform outlines. Tunnels are dotted. |
| [Tracks OSM](https://steamcommunity.com/sharedfiles/filedetails/?id=3758067242) | The most detailed. Splits high-speed, main and branch lines, yards and spurs, plus subway, tram, light rail, monorail, funicular, ferries, cable cars and busways. Add its optional [Track Supplement](https://github.com/adlet542/NIMBY-Rails-Track-Supplement) map source to also get construction, proposed and abandoned lines and newer data (August 2026). |
| [1.19 Openrailwaymap Style](https://steamcommunity.com/sharedfiles/filedetails/?id=3781639341) | Tracks in OpenRailwayMap's colours. |
| [Purple's Rail Addon Mapstyle](https://steamcommunity.com/sharedfiles/filedetails/?id=3782187073) | A rail overlay made to match Purple's Daytime and Nighttime map styles. |
| [AVP map tracks](https://steamcommunity.com/sharedfiles/filedetails/?id=3821864699) | Like Tracks OSM, but for the AVP Maps, a separate download that replaces the game's map with one that has more detail (speeds, gauges, past and planned lines). Needs that map installed. |

These work well alongside the track styles:

| Mod | What it does |
| --- | --- |
| [Map default vector hide](https://steamcommunity.com/sharedfiles/filedetails/?id=3795949811) | Hides everything on the default map except tracks and labels. Handy over a satellite map. |
| [OpenRailwayMap: In-Game Speedoverlay](https://steamcommunity.com/sharedfiles/filedetails/?id=3050861837) | Colours the game's speed overlay for *your* tracks like OpenRailwayMap's speed map. It doesn't show real-world data. |
| [OpenRailwayMap Base MapStyle](https://steamcommunity.com/sharedfiles/filedetails/?id=3049352916) | Makes the base map grey like OpenRailwayMap's background. Made before 1.19, so check its page before relying on it. |

### Older mods (1.18 and earlier only)

These were made for the map system in 1.18 and earlier, and most are marked deprecated by their authors. They draw nothing in 1.19 because the 1.19 map stores railways differently.

| Mod | What it drew |
| --- | --- |
| [Openrailwaymap Heavy Rail](https://steamcommunity.com/sharedfiles/filedetails/?id=3049302118) | Main line rail |
| [Openrailwaymap Light Rail](https://steamcommunity.com/sharedfiles/filedetails/?id=3049305999) | Light rail and narrow gauge |
| [Openrailwaymap Disused Rail](https://steamcommunity.com/sharedfiles/filedetails/?id=3049306631) | Disused and removed lines |
| [Heritage/Tourism](https://steamcommunity.com/sharedfiles/filedetails/?id=3049307731) | Heritage railways |
| [Openrailwaymap Proposed and under construction rail](https://steamcommunity.com/sharedfiles/filedetails/?id=3062736687) | Planned lines |
| [OpenTransportMap Platforms](https://steamcommunity.com/sharedfiles/filedetails/?id=3049309526) | Platforms |
| [Electrification](https://steamcommunity.com/sharedfiles/filedetails/?id=3049351770) | Electrification type |
| [Show Electrification](https://steamcommunity.com/sharedfiles/filedetails/?id=3049334842) | Electrified or not |
| [Show existing Railways up to 1.18](https://steamcommunity.com/sharedfiles/filedetails/?id=3559828768) | Tracks by type |
| [Transport Overlay - Melbourne & PTV](https://steamcommunity.com/sharedfiles/filedetails/?id=3054301495) | Melbourne's network in its line colours |

## 2. OpenRailwayMap raster tiles

OpenRailwayMap runs a tile server that hands out ready-made pictures of its map. NIMBY Rails can show those pictures as a map source, with no mod.

### How to set it up

1. Open **Map options → Sources** and click **New source**.
2. Give it a name, set **Origin** to **HTTP** and paste one of the URLs below.
3. Set **Data format** to **Generic raster** and click **Create**.

| Map | URL |
| --- | --- |
| Infrastructure (tracks, stations, switches) | `https://tiles.openrailwaymap.org/standard/{z}/{x}/{y}.png` |
| Max speeds | `https://tiles.openrailwaymap.org/maxspeed/{z}/{x}/{y}.png` |
| Signals and train protection | `https://tiles.openrailwaymap.org/signals/{z}/{x}/{y}.png` |
| Electrification | `https://tiles.openrailwaymap.org/electrification/{z}/{x}/{y}.png` |
| Track gauge | `https://tiles.openrailwaymap.org/gauge/{z}/{x}/{y}.png` |

Add one source per map you want. Each has its own checkbox and opacity slider, so you can switch between them.

### Pros

- Nothing to install. Paste a URL and it works.
- Shows things the game's map doesn't have: signals, speeds, electrification and gauges, with labels.
- The data trails OpenStreetMap by a few minutes to a day.

### Cons

- Each tile is a picture, so lines and labels get blurry when you zoom in close, and you can't hide parts of it.
- You need an internet connection.
- It runs on a volunteer server. Their [terms of use](https://wiki.openstreetmap.org/wiki/OpenRailwayMap/API#Terms_of_use) allow small, non-commercial use like this, but they can block heavy users and give no guarantee it stays up.
- Tunnels and bridges are drawn, but you can't tell one underground level from another.

## 3. The ORM levels endpoint with a style mod

We run our own OpenRailwayMap server at `orm.sorlie.io`. Its levels endpoint sends the railway data itself (not pictures), sorted into 11 vertical levels from the OpenStreetMap `layer` tag: Underground5 to Underground1, Ground, and Elevated1 to Elevated5. The [ORM Vertical Layers](https://steamcommunity.com/sharedfiles/filedetails/?id=3763998309) Workshop mod tells the game how to draw it.

### How to set it up

1. Subscribe to [ORM Vertical Layers](https://steamcommunity.com/sharedfiles/filedetails/?id=3763998309).
2. Open **Map options → Sources** and click **New source**.
3. Set **Origin** to **HTTP**, paste `https://orm.sorlie.io/levels.json` as the URL, set **Data format** to **Mapbox Vector Tile** and click **Create**.
4. Quit to the main menu and load your save again. The levels only show up under the source after a reload.
5. Select the new source, open the **Style** tab and tick **ORM Vertical Layers**.
6. Click the arrow next to the source to see its levels, and tick the ones you want.

### Pros

- Turn each level on and off. Hide everything except the deep subway lines, or only show viaducts.
- Sharp at every zoom because the game draws the lines itself.
- Updated from OpenStreetMap every night.
- Covers the whole world. Shows construction and proposed lines, and platforms from zoom 14.
- You don't need Turnout.

### Cons

- Needs the mod and a reload before anything shows up.
- Tracks and platforms only. No signals, speeds or electrification.
- Main lines appear from zoom 8, trams and subways from about zoom 10, and platforms from zoom 14. Past zoom 14 the game stretches the zoom 14 data.
- Needs an internet connection, and depends on our server being up.

[OpenHistoricalMap Railways Overlay](https://steamcommunity.com/sharedfiles/filedetails/?id=3781288743) works the same way with OpenHistoricalMap's data: every railway that ever ran, coloured by type. Its source URL is `https://vtiles.openhistoricalmap.org/maps/ohm.json`.

## 4. Turnout's renderer

[Turnout](https://github.com/SuperManifolds/Turnout) is a free companion app for NIMBY Rails. It downloads OpenRailwayMap's data and draws it on your PC in the full openrailwaymap.app style. The game picks up the finished tiles from a small server Turnout runs on your PC.

### How to set it up

1. Download and install Turnout from the [latest release](https://github.com/SuperManifolds/Turnout/releases/latest).
2. In Turnout, pick what the OpenRailwayMap overlay should show: the track view (speed, electrification, gauge, operator and more), signals, stations, platforms and switches.
3. Click the copy button next to the OpenRailwayMap overlay. This copies a URL that keeps those settings.
4. In NIMBY Rails, open **Map options → Sources → New source**, set **Origin** to **HTTP**, paste the URL, set **Data format** to **Generic raster** and click **Create**.
5. To switch between views in game, change the settings in Turnout, copy again and add another source.

Turnout has to be running whenever the game loads tiles. Closing its window keeps it in the tray. It can also start itself with NIMBY Rails: the first-launch tutorial gives you a line to paste into the game's Steam launch options.

### Pros

- The most detail of any option: every openrailwaymap.app view, signal types, station and platform styles.
- You choose exactly what's drawn, and can keep several setups as separate sources.
- By default the data comes from `orm.sorlie.io`, updated nightly. You can point Turnout at openrailwaymap.app or your own server in Settings.
- You can save an area for offline use.
- Turnout can also put other maps in the game (satellite, CartoMetro metro maps, your own KML or shapefiles) and import real tracks as blueprints.

### Cons

- Turnout has to be running, and drawing tiles uses some of your PC's graphics card and memory.
- The tiles are pictures, so labels can't be toggled in game and get soft when you zoom past the detail level.
- The first view of a new area takes a moment while Turnout draws it.
- Needs a graphics card it can draw with. It won't work in a virtual machine without GPU access.

## Data and credits

Railway data © [OpenStreetMap contributors](https://www.openstreetmap.org/copyright), available under the ODbL. Map styles and raster tiles by [OpenRailwayMap](https://www.openrailwaymap.org/) (CC BY-SA 2.0). The Workshop mods above belong to their authors. Problems with options 3 and 4 go to [Turnout's issue tracker](https://github.com/SuperManifolds/Turnout/issues).
