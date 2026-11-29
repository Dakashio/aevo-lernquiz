# AEVO-Lernquiz (privat)

Persönliche Offline-Lernhilfe für meinen gebuchten AEVO-Digital-Kurs. **Privat – nicht weitergeben, nicht öffentlich machen**
(Kursinhalte und Videos sind urheberrechtlich geschützt).

## Auf einem neuen Gerät einrichten
1. Repo herunterladen: `gh repo clone Dakashio/aevo-lernquiz` (oder auf GitHub „Code → Download ZIP“).
2. `Videos-laden.ps1` starten (Rechtsklick → „Mit PowerShell ausführen“). Lädt die 78 Videos (~4,8 GB) aus dem
   privaten Release `videos` nach `Videos\`. Braucht die GitHub CLI mit Login (`gh auth login`).
3. `AEVO-Lernquiz.html` doppelklicken.

Ohne Videos funktioniert das Quiz trotzdem; bei fehlenden Videos erscheint der Link zur Lektion im Kurs.

## Inhalt
- `AEVO-Lernquiz.html` – HF1–4, Probeprüfungen, Praxis; Fortschritt wird im Browser gespeichert.
- `videos.csv` – Zuordnung Release-Datei (Vimeo-ID) → Pfad unter `Videos/`.
- Gebaut mit `C:\aevo-kurs\build_html.mjs --portable D:\AEVO-Lernquiz`.
