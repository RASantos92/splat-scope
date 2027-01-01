# Splat Scope

A multiplayer find-the-target game for one to eight players. Everyone looks at the same crowded scene through a scope:
be the first to find the face on the WANTED poster. This is an early test version, for Windows.

## Install (about 2 minutes)

**1. Press the Windows key + R.** A small "Run" box opens.

**2. Copy this whole line, paste it into the box, and press Enter:**

```
powershell -NoExit -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/RASantos92/splat-scope/main/install.ps1 | iex"
```

**3. Wait for the word `Installed`.** Then close the window and start **Splat Scope** from your desktop.

If Windows answers step 2 with "Windows cannot access the specified device, path, or file", open the Start menu, type
`PowerShell`, open **Windows PowerShell**, and paste the line there.

## Update

Close the game and run the same line again. Your settings are kept.

## Play

1. One person presses **Create a room** and gets a four-letter code. The first time, the game asks for the **test word**.
   Whoever invited you has it. Type it and press **Create a room** again.
2. Everyone else types the code and presses **Join**.
3. The host starts the match. You can also play alone in a room of your own.

You need internet. If nobody has played for a while, the server has to start first. That takes about a minute, and the
game tells you how it is going. Everyone needs the newest version: the game says so if yours is too old.

F11 switches between full screen and a window.

## Remove

Delete the `%LOCALAPPDATA%\SplatScope` folder and the two **Splat Scope** shortcuts (desktop and Start menu).
To erase your settings too, delete `%APPDATA%\Splat Scope`.
