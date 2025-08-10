# FreeDrive 3D — SteamDrop (Peds)

- 3D GTA-like sandbox with **buildings** and **pedestrians** walking.
- Import-ready: `_Boot.tscn` preloads assets and jumps to `Main.tscn`.
- Windows export preset with **Embed PCK** ON (single EXE).
- No rcedit requirement in the preset.

## Export to Windows
Use the PowerShell helper for one-shot export (auto-installs templates):
`build\Export-Windows.ps1`

Or export from the editor: Project → Export… → Windows Desktop → Export Project.

---

## Zero-setup build (no Godot install): GitHub Actions
1) Create a new (private) GitHub repo and push these files.
2) Go to the **Actions** tab → run **Build Windows EXE (Godot 4)**.
3) After it finishes, download the artifact **FreeDrive3D-windows** → inside is `FreeDrive3D.exe` ready for Steam.

This CI grabs Godot headless + export templates on the runner and exports with **Embed PCK** on, so the result is a single `.exe`.
