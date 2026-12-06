Diablo II (port) on the Anbernic RG DS Plus (BananaOS) - test build
====================================================================

This is the fan-made Diablo II engine (github.com/rodrireddev/d2r-re-imagination)
built for the RG DS Plus. It has no Blizzard files: you import them from
your own Diablo II: Resurrected. For now it uses the top screen only.

1. Install
----------
Unzip the whole zip into BananaOS's ports folder, /data/roms/ports, so you
get "Diablo II.sh" and the hidden folder .data/d2port next to it. Copy the
hidden .data folder too (on a Mac, Cmd+Shift+. shows it in Finder).

2. Import the game files (once, on a PC with Diablo II: Resurrected installed)
-----------------------------------------------------------------------------
The game files must end up in .data/d2port/data (about 1.6 to 2.4 GB).

Windows:
  a. Download diablo2-port-windows.zip from
     github.com/rodrireddev/d2port/releases and extract it anywhere.
  b. Run "Import Diablo II (English).bat" in it (install ffmpeg first with
     "winget install ffmpeg" if you want the cinematics).
  c. Copy the "data" folder it made into .data/d2port/ on the device's
     ports folder (so you have .data/d2port/data/global/...).

Linux:
  Download diablo2-port.zip from the same page, then run its importer with
  --destino pointing at the folder where you unzipped this package (the one
  with "Diablo II.sh" and .data):
     ./d2port-importar --idioma enUS --destino /path/to/this/package
  Then copy the package to /data/roms/ports.

3. Play
-------
Ports > Diablo II. Saved games go to /data/saves/ports/d2port.
The controls are the game's gamepad controls (see the main menu's
CONTROLS page). Quit: Select + Start.

If something goes wrong
-----------------------
.data/d2port/d2port.log has what happened (the device, the video driver,
the controller it found, and any errors). Send it along with your report.

Options (set before "Diablo II.sh" runs, or edit the script):
  D2_FILTER=nearest   sharp pixels instead of smoothed (uneven widths: 1.28x)
  D2_RGB565=1         16-bit upload to the GPU (faster, slightly less color)
