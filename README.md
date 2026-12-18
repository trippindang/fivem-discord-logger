# FiveM Discord Live Logger

Standalone FiveM resource written in Lua that sends real-time server events to a Discord channel via webhook.

## Features
- Logs player connection events (`playerConnecting`) with ping.
- Logs player disconnection events (`playerDropped`) with disconnect reason.
- Includes a `/logtest` command to verify webhook integration.

## Installation
1. Clone or download this repository into your FiveM server's `resources` folder.
2. Copy `config.example.lua` and rename it to `config.lua`.
3. Put your Discord Webhook URL inside `config.lua`.
4. Add `ensure fivem-discord-logger` to your `server.cfg`.

## Security Note
Never commit `config.lua` containing your live webhook URL to a public repository. It is already excluded via `.gitignore`.
THIS IS NOT A PUBLIC CONCERN, ONLY FOR FiveM DEVELOPERS
