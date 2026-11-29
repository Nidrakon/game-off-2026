class_name SpeechSettings
extends Resource
## Einstellungen fuer die Sprueche des Professors (Doku 2.8, 3.6). Die Werte
## stehen in data/speech_settings.tres und lassen sich im Inspector aendern.
## Texte in dialogues/speech.json (Listen "quips_random", "quips_respawn").

@export_group("Zufaellige Sprueche")
## Kleinster und groesster Abstand zwischen zwei Spruechen (Sekunden Spielzeit).
@export_range(1.0, 600.0, 1.0, "or_greater") var random_interval_min := 25.0
@export_range(1.0, 600.0, 1.0, "or_greater") var random_interval_max := 50.0
## Wartezeit bis zum ersten Spruch nach dem Levelstart (Sekunden).
@export_range(0.0, 600.0, 1.0, "or_greater") var first_delay := 6.0
## Zufaellige Sprueche ganz abschalten.
@export var random_enabled := true
## Sprueche kommen nur, wenn der Professor so lange still auf dem Boden steht
## (Sekunden), und verschwinden, sobald er laeuft oder springt (seit v0.77).
@export_range(0.0, 10.0, 0.1) var idle_required := 1.0

@export_group("Respawn")
## Wahrscheinlichkeit fuer einen Respawn-Spruch nach dem Tod (0 bis 1).
@export_range(0.0, 1.0, 0.05) var respawn_chance := 1.0
## Wartezeit nach dem Erscheinen in der Klonstation (Sekunden). Kurz, damit
## der Spruch noch waehrend der Erscheinen-Sperre auftaucht.
@export_range(0.0, 5.0, 0.05) var respawn_delay := 0.15
## So lange bleibt der Respawn-Spruch mindestens stehen, auch wenn der
## Professor sofort losrennt (Sekunden, seit v0.84); danach verschwindet er
## beim Laufen wie die anderen Sprueche.
@export_range(0.0, 10.0, 0.1) var respawn_min_time := 1.6

@export_group("Sprechblase")
## Grundzeit und Zusatzzeit pro Zeichen, die eine Blase stehen bleibt.
@export_range(0.5, 10.0, 0.1) var bubble_base_time := 2.0
@export_range(0.0, 0.3, 0.005) var bubble_time_per_char := 0.05
## Deckkraft der weissen Flaeche (0 = durchsichtig, 1 = deckend, seit
## v0.87); Rand, Spitze und Text bleiben deckend. Ausnahme in Doku 1.7.
@export_range(0.3, 1.0, 0.05) var bubble_fill_alpha := 0.75
