# Waypoint Range

Use `/range` to measure the straight-line map distance to your GPS pin. Use `/range mi` for miles. Elevation and road bends are ignored.

## Installation

Copy the folder as `resources/fivem-wayrange` and add `ensure fivem-wayrange` to `server.cfg`. Restart the server. No framework or database required.

## Testing

Run `lua test.lua` from this directory for mocked command checks. Verify the commands in FiveM before deploying.
