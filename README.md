<img width="432" height="243" alt="poprp_driveby" src="https://github.com/user-attachments/assets/27fb933d-ce0c-49c5-a234-2d853e549ced" />

# FiveM Driveby Animation Overhaul

A full overhaul of driveby animations in FiveM by [Wolf Fire Modz](https://www.youtube.com/@wolffiremodz) and [Popcorn RP](https://discord.gg/popcornroleplay)! 


Video Preview Here: https://www.youtube.com/watch?v=yQS_rSWEOdA

## Dependencies:

- Ox_lib (Optional, but recommended for the best experience) = Set `UseOxLib = true` to enable the integration.

## Install

1. Copy the `poprp_driveby` folder into `resources`. Keep `fxmanifest.lua`, `data` and `stream` together. Install only one copy.
2. Add `ensure poprp_driveby` to `server.cfg`. The default configuration needs no framework, inventory, HUD or library.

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


## Compatibility

- Scripts that force a camera mode or disable passenger drive-bys can interrupt a lean. The resource checks native death and handcuff status. Framework-specific downed or restraint states need a corresponding check in `DrivebyAim.context` in [client/aim.lua](client/aim.lua).
- Camera scripts can check the client export `exports.poprp_driveby:ownsDriveByCamera()` or listen for the local event `poprp_driveby:cameraChanged`, which passes a boolean.
- Vehicle layouts and window limits live in [config.lua](config.lua). [Front passenger fits](data/front_passenger_fits.lua) match models to animations. Custom bodies may need an individual fit.
- The stream includes four shared vehicle animation dictionaries named `veh@std@ds@base`, `veh@std@ps@base`, `veh@std@rds@base` and `veh@std@rps@base`. Check for other resources replacing those names.

For a quick test, try the front and both rear seats of an Asea with a second player watching. Check the key prompt, first-person aim transfer, both window limits, tucking and changing seats. For temporary camera diagnostics, add `setr poprp_driveby_trace 1` before startup. This sends aim samples to your server during a lean. Tracing is off by default.
