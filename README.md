# Darkness Warp 🌌

A highly optimized, standalone teleportation script for FiveM with cinematic camera transitions.

## Overview

This resource allows server owners to set up warp/teleport points around the map. It features a seamless, scripted camera transition when a player teleports while inside a vehicle, making the experience much more immersive than a standard cut-to-black loading screen. For pedestrians on foot, it acts as a standard instant teleport.

## Features

- **Cinematic Vehicle Warps**: Smooth camera FOV and positional transitions.
- **Standalone**: Does not require ESX, QBCore, or any other framework.
- **Highly Optimized**: Runs at `0.00ms` when idle, utilizing vector math for distance checks.
- **Configurable**: Easily add new locations and customize marker colors in `config.lua`.

## Installation

1. Download or clone this repository.
2. Place the `darkness-warp` folder into your server's `resources` directory.
3. Add `ensure darkness-warp` to your `server.cfg`.

## Configuration

Edit the `config.lua` file to add your custom coordinates. You can also specify RGB values for each warp marker to fit your server's aesthetic.

---

_Maintained by Sepehr Gorji._
