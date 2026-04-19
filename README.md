# robotnix-builds

Build LineageOS images for Galaxy A52s 5G and ThinkPhone using [robotnix](https://github.com/nix-community/robotnix).

## Devices

| Device | Codename | LineageOS | Android |
|--------|----------|-----------|---------|
| Samsung Galaxy A52s 5G | `a52sxq` | 23.2 | 16 |
| Motorola ThinkPhone | `bronco` | 22.2 | 15 |

## Requirements

- NixOS with flakes enabled
- At least 250GB free disk space
- 16GB+ RAM (32GB recommended)
- `adb` and `fastboot` installed

## Building

```bash
# Galaxy A52s 5G
nix build .#robotnixConfigurations.galaxyA52s.img

# ThinkPhone
nix build .#robotnixConfigurations.thinkphone.img
```

The result is a `.zip` file accessible via the `result` symlink.

## Available outputs

Each configuration provides these attributes:

| Output | Description |
|--------|-------------|
| `.img` | Flashable image zip (use with `fastboot update`) |
| `.ota` | OTA update zip |

```bash
# Build OTA instead
nix build .#robotnixConfigurations.galaxyA52s.ota
```

## Installing

### Prerequisites

1. Unlock the bootloader on your device
2. Install the required firmware version:
   - **a52sxq**: Android 13/14 stock firmware
   - **bronco**: Android 14 stock firmware
3. Enable USB debugging in Developer Options

### Galaxy A52s 5G (a52sxq)

1. Flash vbmeta.img using Odin (see [LineageOS wiki](https://wiki.lineageos.org/devices/a52sxq/install))
2. Flash Lineage Recovery using Odin
3. Boot into recovery (Volume Up + Power while connected to USB)
4. Factory Reset → Format data / factory reset
5. Sideload the built image:
   ```bash
   adb -d sideload result
   ```
6. Reboot system

### ThinkPhone (bronco)

1. Unlock bootloader via [Motorola's portal](http://motorola-global-portal.custhelp.com/app/standalone/bootloader/unlock-your-device-a)
2. Download boot.img, dtbo.img, vbmeta.img, vendor_boot.img from [LineageOS downloads](https://download.lineageos.org/devices/bronco)
3. Flash additional partitions:
   ```bash
   fastboot flash boot boot.img
   fastboot flash dtbo dtbo.img
   fastboot flash vbmeta vbmeta.img
   fastboot flash vendor_boot vendor_boot.img
   fastboot reboot bootloader
   ```
4. Flash Lineage Recovery:
   ```bash
   fastboot flash recovery recovery.img
   ```
5. Boot into recovery (Volume Down + Power, select Recovery mode)
6. Factory Reset → Format data / factory reset
7. Sideload the built image:
   ```bash
   adb -d sideload result
   ```
8. Reboot system

## Configuration

Edit the device-specific `.nix` files to customize your build:

- `galaxyA52s.nix` — Galaxy A52s 5G configuration
- `thinkphone.nix` — ThinkPhone configuration

Common options:

```nix
{
  device = "a52sxq";          # Device codename
  flavor = "lineageos";       # ROM flavor
  flavorVersion = "23.2";     # LineageOS version
  stateVersion = "3";         # Robotnix state version

  apps.fdroid.enable = true;  # Include F-Droid
  microg.enable = true;       # Include MicroG
  ccache.enable = true;       # Enable build cache (requires sandbox setup)
}
```

## ccache

ccache speeds up rebuilds by caching compiled objects. Requires `/var/cache/ccache` to be accessible inside the Nix sandbox.

## Updating

```bash
nix flake update
nix build .#robotnixConfigurations.galaxyA52s.img
```
