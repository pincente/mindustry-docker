# Config Presets Directory

This directory contains example content patch presets for the Mindustry server.

## How to Use

1. Copy an example preset (remove `.example` extension):
   ```bash
   sudo cp config/presets/hard-mode.patch.json.example /opt/mindustry/data/config/patches/hard-mode.patch.json
   ```

2. Customize the patch values as needed

3. Restart the server to apply:
   ```bash
   make restart
   ```

## Available Presets

- `hard-mode.patch.json.example` - Increased difficulty
- `casual-mode.patch.json.example` - Relaxed gameplay
- `economy-boost.patch.json.example` - Faster production

## Creating Custom Presets

Follow the [Mindustry Content Patches documentation](https://mindustrygame.github.io/wiki/contentpatches/) to create custom patches.

Patch files should be placed in `/opt/mindustry/data/config/patches/`.
