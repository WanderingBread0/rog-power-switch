# rog-power-switch

A simple GUI for switching between power profiles on ASUS ROG laptops running Linux Mint (or any Ubuntu-based distro with `asusctl`).

Switches the **platform profile** and **battery charge limit** instantly — no logout required.

![Battery · Balanced · Performance selector](https://placehold.co/480x200?text=Battery+%C2%B7+Balanced+%C2%B7+Performance)

## Profiles

| Mode | Platform Profile | Charge Limit |
|---|---|---|
| Battery | Quiet | 80% |
| Balanced | Balanced | 90% |
| Performance | Performance | 100% |

**Platform profile** sets the CPU power limits and fan behavior at the firmware level.  
**Charge limit** stops the battery at that percentage to protect long-term cell health.

GPU is left in On-Demand mode permanently — the dGPU spins up automatically when any app needs it.

## Requirements

- [`asusctl`](https://gitlab.com/asus-linux/asusctl) — ROG hardware control daemon
- `zenity` — pre-installed on Linux Mint / GNOME-based desktops

## Install

```bash
git clone https://github.com/WanderingBread0/rog-power-switch.git
cd rog-power-switch
bash install.sh
```

Then launch **ROG Power Switch** from your application menu, or run `rog-power-switch` from a terminal.

## Manual run (no install)

```bash
bash rog-power-switch.sh
```

## Tested on

- ASUS ROG Strix with NVIDIA dGPU
- Linux Mint 22.3
- asusctl 6.x

## License

MIT
