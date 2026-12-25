# poprp_driveby v1.1.0

FiveM passengers can lean out of a front or rear side window and aim with a one-handed weapon. Other players see the lean through OneSync.

## Install

1. Enable OneSync on your FiveM server.
2. Copy the `poprp_driveby` folder into `resources`. Keep `fxmanifest.lua`, `data` and `stream` together. Install only one copy.
3. Add `ensure poprp_driveby` to `server.cfg`. The default configuration needs no framework, inventory, HUD or library.
4. Connect with a fresh client after installing or updating the animations.

## Use

Sit in a supported window seat in a networked car and equip a pistol. The window rolls down when you lean out. You always control when to fire.

- **Toggle mode** is the default. Aim normally to shoot from your seat. Tap **Left Ctrl** or use `/passengerlean` to lean out. Your character holds aim until you tap again to tuck in. You can toggle while already aiming. Change the key under **Settings → Key Bindings → FiveM → Passenger window: lean out / tuck in**.
- **Automatic mode** uses the normal [passenger aim control](https://docs.fivem.net/docs/game-references/controls/). Set `AutoLeanOnAim = true` in [config.lua](config.lua). Hold **right mouse** or **LT** to lean out and aim. Release to tuck in, even during entry. There is no separate keybind, command or lean prompt. If a seat change or interruption ends the lean, release aim and press again.

Both modes keep your sightline when it fits the window. A first-person lean temporarily switches to third person and restores your view when you tuck in. If you look beyond the opening, firing pauses until you turn back. Drivers, mounted weapons and unsupported seats keep their usual controls. Raise the roof on supported convertibles.

## Configuration

Edit the `Config` table near the top of [config.lua](config.lua) and restart the resource.

| Setting | Default | Effect |
| --- | --- | --- |
| `AutoLeanOnAim` | `false` | Set to `true` to lean automatically while holding passenger aim. |
| `UseOxLib` | `false` | Enables ox_lib notifications and, in toggle mode, keybinds and cached vehicle and seat checks for the idle prompt. |
| `LeanKey` | `'LCONTROL'` | Sets the default toggle key for players without a saved binding. |
| `ShowHint` | `true` | Shows the native lean or tuck prompt in toggle mode. |

### Optional ox_lib

Set `UseOxLib = true` to enable the integration. The [public ox_lib v3.43.2 release](https://github.com/overextended/ox/releases/tag/v3.43.2) includes both `cfxlua-require` and `ox_lib`. Install both folders from its `ox_lib.zip` and start them in this order.

```cfg
ensure cfxlua-require
ensure ox_lib
ensure poprp_driveby
```

In toggle mode, native controls and ox_lib share the `+passengerlean` mapping. If ox_lib is unavailable at startup, native controls and notifications still work. Restart `poprp_driveby` after starting ox_lib to pick it up. Key presses and active leans always check the current seat directly.

## Compatibility

- Scripts that force a camera mode or disable passenger drive-bys can interrupt a lean. The resource checks native death and handcuff status. Framework-specific downed or restraint states need a corresponding check in `DrivebyAim.context` in [client/aim.lua](client/aim.lua).
- Camera scripts can check the client export `exports.poprp_driveby:ownsDriveByCamera()` or listen for the local event `poprp_driveby:cameraChanged`, which passes a boolean.
- Vehicle layouts and window limits live in [config.lua](config.lua). [Front passenger fits](data/front_passenger_fits.lua) match models to animations. Custom bodies may need an individual fit.
- The stream includes four shared vehicle animation dictionaries named `veh@std@ds@base`, `veh@std@ps@base`, `veh@std@rds@base` and `veh@std@rps@base`. Check for other resources replacing those names.

For a quick test, try the front and both rear seats of an Asea with a second player watching. Check the key prompt, first-person aim transfer, both window limits, tucking and changing seats. For temporary camera diagnostics, add `setr poprp_driveby_trace 1` before startup. This sends aim samples to your server during a lean. Tracing is off by default.

## License

Copyright © 2026 PopcornRP. The source code and configuration are released under the [GNU General Public License version 3 only](LICENSE) (`GPL-3.0-only`). Third-party game assets remain subject to their original terms. The optional ox_lib package is distributed separately.
