# HiCAD Consulting-Installer – Releases

Fertige Fassungen von **HiCAD Consulting-Installer** (bis 0.1.55: ISD Dock), dem Programm zum Installieren, Aktualisieren und Entfernen von HiCAD-Plugins und Consulting-Lösungen (ISD intern). Hier liegt nur das fertige Programm, kein Quelltext.

## Installieren

**Setup-Programm:** [IsdDock-Setup.exe](https://github.com/sabitzerm-isd/isd-dock-releases/releases/latest/download/IsdDock-Setup.exe) laden und ausführen. Es installiert für den eigenen Benutzer nach `%LOCALAPPDATA%\Programs\ISD Dock`, ohne Administratorrechte. Das Programm ist nicht signiert; Windows zeigt beim ersten Start des Setups deshalb „Der Computer wurde durch Windows geschützt“ – dort „Weitere Informationen“ und „Trotzdem ausführen“ wählen.

**Oder ohne Setup:** PowerShell öffnen und diese Zeile ausführen:

```powershell
irm https://raw.githubusercontent.com/sabitzerm-isd/isd-dock-releases/main/install.ps1 | iex
```

Das Skript lädt die neueste Fassung, entpackt sie nach `%LOCALAPPDATA%\Programs\ISD Dock`, legt eine Verknüpfung im Startmenü und auf dem Desktop an und startet das Programm. Administratorrechte sind dafür nicht nötig.

Voraussetzung: Windows 10 oder 11 (das .NET Framework 4.8 ist dort schon vorhanden).

## Aktualisieren

Das Programm sieht beim Start selbst nach, ob es hier eine neuere Fassung gibt, und bietet sie an. Von Hand: unten rechts im Programm der Wolken-Knopf.

## Rückmeldung

Im Programm unten rechts der Knopf mit dem Papierflieger: Fehler, Verbesserung, Frage oder „funktioniert“ als vorbereitete Mail an den Betreuer.
