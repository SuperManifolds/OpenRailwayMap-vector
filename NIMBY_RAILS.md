# OpenRailwayMap in NIMBY Rails

NIMBY Rails can show real railways on its map in four ways. They're listed here from the easiest to set up to the most detailed, and each one trades how fresh and detailed the data is against what you have to install. Pick one from the table, then follow its section.

Everything here is for NIMBY Rails 1.19 and newer, where map sources and map styles live in **Map options → Sources**.

## Choosing one

| | In-game data + style mod | ORM raster tiles | ORM levels + style mod | Turnout |
| --- | --- | --- | --- | --- |
| No extra download | ❌ Workshop mod | ✅ | ❌ Workshop mod | ❌ Turnout app |
| Works without a program running | ✅ | ✅ | ✅ | ❌ Turnout must run |
| Works offline | ✅ | ❌ | ❌ | Only areas you saved |
| Data freshness | February 2026, ships with the game | Within a day of OpenStreetMap | Updated nightly | Updated nightly |
| Sharp at every zoom | ✅ | ❌ It's a picture | ✅ | ❌ It's a picture |
| Toggle parts on and off in game | Per map style | ❌ | ✅ Each of 11 levels | One source per setup |
| Platforms | ✅ Most mods, some underground ones missing | ❌ Track numbers only | ✅ | ✅ |
| Signals, speeds, electrification | ❌ | ✅ One map per source | ❌ | ✅ |
| Disused and abandoned lines | ❌ See [Old and disused lines](#old-and-disused-lines) | ✅ | ❌ | ✅ |
| Underground vs elevated | Tunnel or bridge in these mods | Tunnel or bridge only | ✅ 11 levels | Tunnel or bridge only |

If you just want to see where tracks run, start with option 1. If you want to copy real signalling or line speeds, use option 2 or 4. If you build a lot of subways and viaducts, use option 3.

## 1. In-game track data with a style mod

The game's own map already contains railway lines from OpenStreetMap. They are hidden by default. A map style mod tells the game how to draw them.

### How to set it up

1. Subscribe to one of the mods in the table below.
2. Open **Map options → Sources** and click **Default vectors**.
3. Open the **Style** tab, next to the Opacity and Color tabs under the source list.
4. Tick the mod. If you tick more than one, the order in the list decides which one draws on top.
5. If nothing shows up, press F11, click **clear map render and DB cache**, and press F11 again.

### Pros

- Nothing to add or run. The data is already on your disk.
- Works offline and draws as fast as the rest of the map.
- Sharp at every zoom because the game draws the lines itself.
- Lots of styles to choose from.

### Cons

- The data is from when the game's map was built, in February 2026. Lines opened or closed since then won't change until the game ships a new map.
- The game's map keeps only basic railway details: track type, service tracks, tunnels, bridges and the OpenStreetMap layer number. There are no signals, speeds, electrification or gauges.
- Disused, abandoned, proposed and under-construction lines are not in it. See [Old and disused lines](#old-and-disused-lines).
- Some underground platforms are missing from the game's map, so no style can draw those.

### Workshop mods

These all work in 1.19 and newer. Mods made for 1.18 and earlier still appear in the Style list, but they draw nothing.

| Mod | What it draws | Platforms |
| --- | --- | --- |
| [Show existing railways](https://steamcommunity.com/sharedfiles/filedetails/?id=3049116642) | The most used one. Tracks coloured by type: rail, narrow gauge, tram, light rail and metro. Tunnels are dotted. | ✅ Platform outlines. Some underground ones are missing |
| [Tracks OSM](https://steamcommunity.com/sharedfiles/filedetails/?id=3758067242) | The most detailed. Splits high-speed, main and branch lines, yards and spurs, plus subway, tram, light rail, monorail, funicular, ferries, cable cars and busways. Its optional [Track Supplement](https://github.com/adlet542/NIMBY-Rails-Track-Supplement) map source adds construction, proposed and abandoned lines from August 2026 data. | ✅ Platforms as lines and areas. Underground platforms need the Track Supplement |
| [1.19 Openrailwaymap Style](https://steamcommunity.com/sharedfiles/filedetails/?id=3781639341) | Tracks in OpenRailwayMap's colours. | ✅ Grey platforms |
| [Purple's Rail Addon Mapstyle](https://steamcommunity.com/sharedfiles/filedetails/?id=3782187073) | A rail overlay made to match Purple's Daytime and Nighttime map styles. | Not stated on its page |
| [AVP map tracks](https://steamcommunity.com/sharedfiles/filedetails/?id=3821864699) | Like Tracks OSM, but for the AVP Maps: a separate download of tens of GB, built in October 2026, that can replace the game's map or sit next to it as an extra source. It has more detail, such as speeds, gauges, and construction, proposed and closed lines. Needs that map installed. | ✅ Including underground platforms |

These work well alongside the track styles:

| Mod | What it does | Platforms |
| --- | --- | --- |
| [Map default vector hide](https://steamcommunity.com/sharedfiles/filedetails/?id=3795949811) | Hides everything on the default map except tracks and labels. Handy over a satellite map. | Hidden if it sits below your track mod in the Style list, shown if it sits above |
| [OpenRailwayMap: In-Game Speedoverlay](https://steamcommunity.com/sharedfiles/filedetails/?id=3050861837) | Colours the game's speed overlay for *your* tracks like OpenRailwayMap's speed map. It doesn't show real-world data. | ❌ |

## 2. OpenRailwayMap raster tiles

OpenRailwayMap runs a tile server that hands out ready-made pictures of its map. NIMBY Rails can show those pictures as a map source, with no mod.

### How to set it up

1. Open **Map options → Sources** and click **New source**.
2. Give it a name, set **Origin** to **HTTP** and paste one of the URLs below.
3. Set **Data format** to **Generic raster** and click **Create**.

| Map | URL |
| --- | --- |
| Infrastructure (tracks, stations, switch numbers) | `https://tiles.openrailwaymap.org/standard/{z}/{x}/{y}.png` |
| Max speeds | `https://tiles.openrailwaymap.org/maxspeed/{z}/{x}/{y}.png` |
| Signals and train protection | `https://tiles.openrailwaymap.org/signals/{z}/{x}/{y}.png` |
| Electrification | `https://tiles.openrailwaymap.org/electrification/{z}/{x}/{y}.png` |
| Track gauge | `https://tiles.openrailwaymap.org/gauge/{z}/{x}/{y}.png` |

Add one source per map you want. Each has its own checkbox and opacity slider, so you can switch between them.

Platforms: ❌ the infrastructure map labels track numbers at stations but doesn't draw platforms.

### Pros

- Nothing to install. Paste a URL and it works.
- Shows things the game's map doesn't have: signals, speeds, electrification and gauges, with labels.
- Shows disused, abandoned and removed lines, plus lines under construction and proposed.
- OpenRailwayMap keeps it in step with OpenStreetMap. The OpenStreetMap wiki lists a delay of one minute to a day.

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

Platforms: ✅ filled areas in the colour of the line type they serve, each on its own level, from zoom 14. Underground platforms go on their level when mappers have tagged a layer or level.

### Pros

- Turn each level on and off. Hide everything except the deep subway lines, or only show viaducts.
- Sharp at every zoom because the game draws the lines itself.
- Updated from OpenStreetMap every night.
- Covers the whole world. Lines under construction and proposed are in it too.
- You don't need Turnout.

### Cons

- Needs the mod and a reload before anything shows up.
- Tracks and platforms only. No signals, speeds or electrification.
- No disused or abandoned lines.
- Main lines appear from zoom 8, trams and subways from about zoom 10, and platforms from zoom 14. Past zoom 14 the game stretches the zoom 14 data.
- Needs an internet connection, and depends on our server being up.

## 4. Turnout's renderer

[Turnout](https://github.com/SuperManifolds/Turnout) is a free companion app for NIMBY Rails. It downloads OpenRailwayMap's data and draws it on your PC in the full openrailwaymap.app style. The game picks up the finished tiles from a small server Turnout runs on your PC.

### How to set it up

1. Download and install Turnout from the [latest release](https://github.com/SuperManifolds/Turnout/releases/latest).
2. In Turnout, pick what the OpenRailwayMap overlay should show: the track view (speed, electrification, gauge, operator and more), signals, stations, platforms, switches, and whether to include historical lines.
3. Click the copy button next to the OpenRailwayMap overlay. This copies a URL that keeps those settings.
4. In NIMBY Rails, open **Map options → Sources → New source**, set **Origin** to **HTTP**, paste the URL, set **Data format** to **Auto** and click **Create**.
5. To switch between views in game, change the settings in Turnout, copy again and add another source.

Turnout has to be running whenever the game loads tiles. Closing its window keeps it in the tray. On Windows and Linux it can also start itself with NIMBY Rails: the first-launch tutorial gives you a line to paste into the game's Steam launch options.

Platforms: ✅ drawn as areas. Turnout's Platforms setting picks plain, coloured by height, or hidden.

### Pros

- The most detail of any option: every openrailwaymap.app view, signal types, station and platform styles.
- You choose exactly what's drawn, and can keep several setups as separate sources.
- Shows disused lines, and abandoned and removed lines when you turn on historical infrastructure.
- By default the data comes from `orm.sorlie.io`, updated nightly. You can point Turnout at openrailwaymap.app or your own server in Settings.
- You can save an area for offline use.
- Turnout can also put other maps in the game (satellite, CartoMetro metro maps, your own KML or shapefiles) and import real tracks as blueprints.

### Cons

- Turnout has to be running, and drawing tiles uses some of your PC's graphics card and memory.
- The tiles are pictures, so labels can't be toggled in game and get soft when you zoom past the detail level.
- The first view of a new area takes a moment while Turnout draws it.
- Needs a graphics card it can draw with. It won't work in a virtual machine without GPU access.

## Old and disused lines

Up to 1.18, the game's own map kept OpenStreetMap's railway tags as they were, so style mods could draw almost anything mappers had tagged. Show existing railways drew lines under construction in red, proposed lines in orange, and disused or historical lines dotted in black. Other mods showed abandoned lines and heritage railways.

1.19 replaced the map. It's built in the [OpenMapTiles](https://openmaptiles.org/schema/) format, which keeps railways in use (heritage lines included) and drops disused, abandoned, proposed and under-construction ones. The game's developer said on the NIMBY Rails Discord (23 July 2026) that the default map holds whatever OpenMapTiles includes, and that they don't make editorial choices about it. That's why those lines are gone from the game's map, along with some underground platforms. No style mod can bring them back, because the data isn't on your disk.

To see them in 1.19 you need a map source that still has them:

| Option | Disused | Abandoned and removed | Under construction and proposed | Notes |
| --- | --- | --- | --- | --- |
| [Tracks OSM](https://steamcommunity.com/sharedfiles/filedetails/?id=3758067242) + [Track Supplement](https://github.com/adlet542/NIMBY-Rails-Track-Supplement) | Not listed | ✅ | ✅ | A downloaded map file you add as a second source below Default vectors. August 2026 data, works offline. |
| [AVP Maps](https://steamcommunity.com/sharedfiles/filedetails/?id=3821958668) + [AVP map tracks](https://steamcommunity.com/sharedfiles/filedetails/?id=3821864699) | ✅ Listed as closed | ✅ | ✅ | Replaces the game's whole map. Tens of GB, October 2026 data, works offline. |
| ORM raster tiles (option 2) | ✅ | ✅ | ✅ | Brown lines. Abandoned ones are dashed, removed ones more sparsely dashed. |
| ORM levels (option 3) | ❌ | ❌ | ✅ | Faint and dotted in the line type's colour. |
| Turnout (option 4) | ✅ | ✅ With historical infrastructure on | ✅ | You switch each group on and off in Turnout. |
| [OpenHistoricalMap Railways Overlay](https://steamcommunity.com/sharedfiles/filedetails/?id=3781288743) | ✅ | ✅ | ✅ | Every railway that ever ran, from [OpenHistoricalMap](https://www.openhistoricalmap.org/). Add `https://vtiles.openhistoricalmap.org/maps/ohm.json` as a Mapbox Vector Tile source and tick the mod in its Style tab. All eras show at once, since the game has no year filter. |

To rebuild an old alignment, options 2 and 4 are the easiest: OpenRailwayMap has the most up-to-date OpenStreetMap data on disused and abandoned lines. For a line that closed long ago and left little trace on the ground, try OpenHistoricalMap.

## Data and credits

Railway data © [OpenStreetMap contributors](https://www.openstreetmap.org/copyright), available under the ODbL. Map styles and raster tiles by [OpenRailwayMap](https://www.openrailwaymap.org/) (CC BY-SA 2.0). The Workshop mods above belong to their authors. Problems with options 3 and 4 go to [Turnout's issue tracker](https://github.com/SuperManifolds/Turnout/issues).
