Set WshShell = CreateObject("WScript.Shell")

' Le chiffre 0 à la fin est l'instruction qui dit à Windows de cacher la fenêtre
WshShell.Run chr(34) & "sauvegarde_discrete.bat" & chr(34), 0

Set WshShell = Nothing