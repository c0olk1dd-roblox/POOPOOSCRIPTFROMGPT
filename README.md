# Roblox Simple Admin Panel

This is a small, self-contained admin panel that works in any Roblox game you own (or have edit access to). It does **not** rely on `loadstring()` and is safe for published games.

## Install

1. In Roblox Studio, create a **Script** in `ServerScriptService` named `AdminPanel` and paste the contents of `AdminPanel.server.lua`.
2. Create a **LocalScript** in `StarterPlayerScripts` named `AdminPanel` and paste the contents of `AdminPanel.client.lua`.
3. In `AdminPanel.server.lua`, add your **UserId** to the `ADMINS.UserIds` list (recommended) or keep the username.

## Usage

- Press **RightShift** to toggle the panel.
- Type a player name and click an action.

## Notes

- Roblox does not allow `loadstring()` in live games. If you need this for your own game, install the scripts directly as above.
- All server actions are verified server-side to prevent abuse.

## Default Admin

- `Adam_OnGuilded2`
