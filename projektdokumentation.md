# Projektdokumentation: Time Shifter

> **STRIKTE VORGABE: Das Repository ist oeffentlich. Keine persoenlichen
> oder privaten Informationen.** Kein echter Name, keine E-Mail-Adresse,
> keine Telefonnummer, keine Adresse, keine sonstigen persoenlichen Daten,
> weder in Code, Doku, Assets, Commits noch auf der Store-Seite. Einzige
> erlaubte Kennung ist das Pseudonym **Nidrakon**. Details: Regel 15 in 1.4
> und Abschnitt 1.12.

> **So wird diese Vorlage benutzt (Block nach dem Ausfuellen loeschen)**
>
> - Datei als `projektdokumentation.md` in den Projektordner kopieren,
>   daneben `versionsprotokoll.md` (eigene Vorlage).
> - Kapitel fuer Kapitel gemeinsam mit der KI ausfuellen. `[ECKIGE KLAMMERN]`
>   sind Platzhalter. Abschnitte, die nicht gebraucht werden, streichen.
> - Zeilen mit **Ausfuellhinweis** beim Ausfuellen loeschen. Sie beschreiben,
>   was in den Abschnitt gehoert, und halten Erfahrungen aus frueheren
>   Projekten fest.
> - Was noch nicht entschieden ist, kommt unter **Offene Punkte** im
>   jeweiligen Abschnitt. Die Doku darf luecken haben und waechst mit dem
>   Projekt.

**Wo steht was**

| Datei | Inhalt |
| --- | --- |
| `projektdokumentation.md` | Diese Datei: alles Verbindliche (Regeln, Technik, Mechaniken, Story, Aufgaben, aktueller Stand) |
| `versionsprotokoll.md` | Was sich wann geaendert hat (neueste Eintraege oben) |
| `README.md` | Oeffentliche Kurzinfo zum Spiel auf GitHub (Credits, KI-Hinweis) |
| `CLAUDE.md` | Einstieg fuer die KI: verweist auf diese Doku und die strikten Vorgaben |
| `CLAUDE.local.md` | Nur lokal, nicht im Repo: rechnerspezifische Angaben (z. B. Programmpfade) |
| `_inbox/` | Ablage fuer neue Assets und Notizen des Nutzers (siehe 1.7) |

> **Ausfuellhinweis:** Diese Datei ist das Gedaechtnis des Projekts. Der Chat
> kann verloren gehen oder wird bei langen Sitzungen zusammengefasst; was
> hier steht, bleibt. Deshalb gehoert jede dauerhafte Vereinbarung hierher.
> Gleichzeitig liest die KI die Datei vor jedem Schritt: Sie soll
> beschreiben, *was gilt*, nicht *wie es dazu kam* (das steht im
> Versionsprotokoll und in Git). Wird ein Bereich sehr gross (z. B. die
> komplette Handlung), wandert er in eine eigene Datei, und hier bleibt ein
> kurzer Verweis.

---

## Kapitel 1: Grundlagen und technisches Fundament

### 1.1 Arbeitstitel

**Time Shifter** (festgelegt am 04.11.2026)

Der Titel ist ausdruecklich als Arbeitstitel zu verstehen und kann sich im
Lauf der Entwicklung noch aendern.

### 1.2 Leitvision

Ein humorvoller 2D-Puzzle-Plattformer in Pixel Art: Ein verpeilter
Professor muss mit seiner Zeitmaschine, dem **Time Shifter**, aus seinem
eigenen, mit Fallen vollgestopften unterirdischen Labor nach oben
entkommen, weil dort seine Pizza geliefert wird.

Kern der Idee:

- **Lokale, formbare Zeitblase:** Der Time Shifter verlangsamt oder
  beschleunigt die Zeit in einer Blase um den Professor. Nur die Umgebung
  wird beeinflusst, nicht er selbst. Form und Lage der Blase lassen sich
  einstellen.
- **Grundton durchgehend humorvoll:** Der Professor wird Opfer seiner eigenen
  Sicherheitsvorkehrungen und kommentiert das mit trockenen Spruechen.
- **Wichtigstes Spielelement:** Raetsel und Geschicklichkeit mit Objekten,
  deren Tempo man veraendert (Projektile, Pendel, Plattformen, Timer).

Offene Punkte:

- Look, Sound und Musik.

### 1.3 Technische Basis

| Bereich | Festlegung |
| --- | --- |
| Engine | Godot **4.8-dev6** (bewusst diese Entwicklungsversion, festgelegt am 01.11.2026; kein Wechsel ohne Absprache). Export-Templates dafuer sind installiert |
| Programmiersprache | GDScript |
| Zielplattformen | Browser (Web-Export, auf itch.io direkt spielbar) und Windows-PC (Download), festgelegt am 01.11.2026 |
| Veroeffentlichung | itch.io, als Beitrag zur Game Off 2026 (siehe 1.11) |
| Eingabegeraete | Tastatur und Maus (siehe 2.2). Controller und Touch: [offen] |
| Sprachen im Spiel | Nur Englisch (festgelegt am 04.11.2026) |
| Grafikstil | Pixel Art |
| Perspektive | 2D seitlich (Side-Scroller) |
| Tile-Groesse | 16 x 16 px; Professor ca. 30 x 57 px (gut 3,5 Tiles hoch, siehe 1.7) |
| Basisaufloesung | 960 x 540 px (16:9; ganzzahlig skalierbar: x2 = 1920 x 1080, x4 = 3840 x 2160) |
| Skalierung | Stretch-Modus `canvas_items`, Seitenverhaeltnis `keep` (schwarze Raender statt Verzerrung) |
| Texturfilter | Nearest (scharfe Pixel) |
| Renderer | Compatibility (laeuft am zuverlaessigsten im Browser) |
| Fenstermodus | Entwicklung: Fenster 1440 x 810 (x1,5). Fertiges Spiel: Windows Vollbild (auf Full HD genau x2); Browser eingebettet in 960 x 540 (x1) mit Vollbild-Knopf |
| Standardschrift | vorerst Godot-Standardschrift ohne Kantenglaettung (`gui/theme/default_font_antialiasing` aus, damit keine Mischfarben entstehen); eigene Pixelschrift offen |
| Versionsverwaltung | Git, oeffentliches Repo auf GitHub (`Nidrakon/game-off-2026`), Branch `main`, Autor "Nidrakon" mit GitHub-noreply-Adresse (nie eine private E-Mail, siehe 1.12). Die KI fuehrt Pull, Commit, Push, Merge und Pull Requests aus |
| Export | Voreinstellungen "Web" und "Windows" nach `build/` (siehe 6.1) |

> **Ausfuellhinweis:** Zielplattformen, Eingabegeraete und Sprachen frueh
> festlegen, auch wenn sie erst spaeter kommen. Wer von Anfang an weiss,
> dass es eine zweite Sprache oder Touch geben soll, legt Texte und
> Tastenhinweise gleich passend an; nachtraeglich muss man alles anfassen.
> Die Tabelle bleibt knapp (ein bis zwei Zeilen je Feld); Details stehen in
> dem Kapitel, zu dem sie gehoeren.
>
> Erfahrung bei Pixel Art in Godot: Ruckeln und Pixelzittern beim Scrollen
> vermeidet man mit Stretch-Modus `canvas_items` (gezeichnet wird in
> Bildschirmaufloesung), Physik-Interpolation an und einer Kamera, die im
> Physik-Takt nach der Figur nachzieht.

Begruendung Aufloesung und Tiles: Urspruenglich 480 x 270 (04.11.2026).
Am 07.11.2026 erst auf 640 x 360, dann auf Wunsch des Nutzers auf
**960 x 540** erhoeht (festgelegt am 07.11.2026), weil das echte
Professor-Sprite gut 3,5 Tiles hoch ist und bei 480 x 270 ein Fuenftel der
Bildhoehe einnahm. 960 x 540 mit 16er-Tiles zeigt 60 x 33,75 Tiles; die
Figur ist etwa ein Zehntel der Bildhoehe, und Raetsel mit Blase,
Projektilen und Schaltern haben viel Platz. 960 x 540 ist genau halbes Full
HD (Vollbild x2, scharf) und eine uebliche Einbettungsgroesse auf itch.io
(x1). Das Entwicklungsfenster 1440 x 810 ist x1,5; dort koennen einzelne
Pixelreihen ungleich breit wirken, im Vollbild nicht.

**Abweichungen je Plattform:** [z. B. was im Browser anders ist als unter
Windows; siehe Kapitel 6.]

### 1.4 Regeln fuer die KI

1. **Dokumentation zuerst lesen:** Die KI liest die Projektdokumentation,
   bevor sie Code schreibt oder aendert. Alles darin ist verbindlich. Was
   nicht dokumentiert ist, wird vorgeschlagen und nachgefragt, statt
   ungefragt eingebaut zu werden.
2. **Architektur einhalten:** Die KI haelt sich an die festgelegte
   Systemarchitektur bzw. Ordnerstruktur. Abweichungen werden vorher
   angekuendigt und begruendet, nicht einfach umgesetzt.
3. **Nur bauen, was verlangt ist:** Nichts auf Vorrat. Das Ergebnis muss
   lauffaehig und testbar sein, inklusive kurzer Anleitung, was zu testen
   ist (Arbeitsweise siehe Kapitel 4).
4. **Datengetrieben bauen:** Inhalte (Texte, Items, Level-Daten, Werte,
   Konfigurationen) gehoeren wo immer moeglich in Datendateien statt hart in
   den Code, damit sie spaeter ohne Programmierkenntnisse erweiterbar sind.
   Alle Texte, die im Spiel angezeigt werden, liegen mit einer ID in
   Datendateien (Voraussetzung fuer Lektorat und Uebersetzung).
5. **Modular und uebersichtlich bauen:** Klar getrennte Systeme mit sauberen
   Schnittstellen, viele kleine Dateien bzw. Skripte mit je einer klaren
   Aufgabe statt langer Monolith-Skripte.
6. **Nur aktuelle Engine- bzw. Sprach-Syntax verwenden:** Keine veraltete
   Syntax einer frueheren Engine-Version. Bei Unsicherheit zu einer API
   lieber nachfragen, statt etwas zu erfinden.
7. **Bestehenden Code respektieren:** Bei Fehlermeldungen oder vorhandenem
   Code vom aktuellen Stand ausgehen, nichts unnoetig neu schreiben, was
   bereits funktioniert.
8. **Dokumentation nach jedem Schritt aktualisieren:** Die KI pflegt die
   Aenderungen direkt in `projektdokumentation.md` ein (betroffene Kapitel,
   Aufgabenliste, Aktueller Stand) und ergaenzt einen Eintrag in
   `versionsprotokoll.md`. In der Antwort werden die Doku-Aenderungen
   **nicht** aufgelistet.
9. **Bei Unklarheiten nachfragen statt raten:** Wenn etwas nicht eindeutig
   ist, wird aktiv nachgefragt.
10. **Kenntnisstand beruecksichtigen:** Die KI passt Erklaertiefe und
    Code-Kommentare an den Kenntnisstand des Nutzers an (siehe unten).
11. **Vereinbarungen sofort festhalten:** Jede dauerhafte Anweisung aus dem
    Chat ("ab jetzt immer ...", "generelle Regel: ...", Stilvorgaben,
    Arbeitsablaeufe) traegt die KI sofort in den passenden Abschnitt dieser
    Doku ein, nicht erst am Ende. Der Chat ist nicht dauerhaft, die Doku
    schon.
12. **Selbst pruefen vor der Uebergabe:** Soweit moeglich prueft die KI ihr
    Ergebnis selbst (Start ohne Fehler, automatisierte Testlaeufe,
    Bildaufnahmen). In der Antwort steht, was sie geprueft hat und was nur
    der Nutzer beurteilen kann (Spielgefuehl, Aussehen, Ton).
13. **Bei Pruefauftraegen erst berichten, dann aendern:** Bei Lektorat,
    Review, Fehlersuche oder Analyse meldet die KI zuerst ihre Funde und
    Vorschlaege und aendert erst nach Freigabe.
14. **Eigenstaendig gestalten:** Vorbilder aus anderen Spielen dienen nur
    als Inspiration. Grafiken, Musik, Texte und Figuren werden nicht
    kopiert, sondern eigenstaendig erstellt. Fremde Assets nur mit passender
    Lizenz; die Lizenzdatei liegt neben dem Asset.
15. **Keine persoenlichen Daten (strikt, ohne Ausnahme):** Das Repo ist
    oeffentlich. Die KI schreibt niemals persoenliche oder private
    Informationen in Dateien, Commits, Commit-Nachrichten, Branch-Namen,
    Pull Requests, Issues, Assets oder Store-Texte. Vor jedem Commit prueft
    sie die Aenderungen darauf. Einzelheiten in 1.12.
16. **Jam-Regeln einhalten:** Alles, was die Teilnahme an der Game Off 2026
    gefaehrden koennte (Deadline, oeffentliches Repo, Lizenzen), hat Vorrang.
    Die KI weist rechtzeitig auf die Deadline hin (siehe 1.11).
17. **Zeiten jedes Bausteins einstellbar (festgelegt am 10.11.2026):** Jeder
    Baustein mit Takt, Tempo oder Dauer bekommt dafuer Parameter im
    Inspector, damit der Nutzer beim Levelbau steuern kann, wie schnell er
    laeuft. Wo mehrere Exemplare gegeneinander versetzt laufen sollen, kommt
    ein Startversatz dazu. Alle diese Zeiten laufen in der Zeitblase mit.

**Kenntnisstand des Nutzers:** Erste kleine Spiele mit Godot entwickelt,
Basiskenntnisse in GDScript. Daraus folgt:

- Erklaerungen in einfacher Sprache; Godot-Grundbegriffe (Node, Szene,
  Signal) werden vorausgesetzt, fortgeschrittene Begriffe (z. B. Shader,
  Resource, Autoload, Physik-Ebenen) beim ersten Auftreten kurz erklaert.
- Code-Kommentare (auf Deutsch) erklaeren, *was* ein Abschnitt tut und
  *warum*, besonders bei nicht offensichtlicher Logik.
- Schritte im Editor (wo klicken, welche Einstellung) konkret beschreiben,
  wenn der Nutzer selbst etwas im Editor tun soll.

**Antwortform nach einem Schritt:**

- Kurz, was gebaut bzw. geaendert wurde.
- **Neu zu testen:** nur das, was neu ist. Grundbedienung (Editor oeffnen,
  Spiel starten) wird nicht jedes Mal erklaert.
- **Annahmen:** wenn die KI selbst entschieden hat (z. B. im Block-Modus,
  siehe 4.3), jede Annahme einzeln, damit der Nutzer sie pruefen kann.
- Am Ende eine **Kurzinfo zum naechsten Schritt** (Nummer und Titel).

**Ablaeufe rund um jeden Schritt:**

- **Commit:** erst, wenn der Nutzer mit einem Schritt zufrieden ist
  (festgelegt am 04.11.2026). Nicht jeder kleine Teilschritt wird committet;
  Nachbesserungen am selben Schritt kommen in denselben Commit. Nach dem
  Commit wird gepusht. Commit-Nachricht auf Englisch (oeffentliches Repo),
  Muster "Step 12: Title (v0.x)".
- **Editor:** [z. B. Nach jedem Schritt oeffnet die KI den Editor mit dem
  Projekt, falls er nicht laeuft.]
- **Projektdatei:** Bevor die KI die Projekteinstellungen (`project.godot`)
  direkt aendert, bittet sie, den Editor zu schliessen, weil der Editor die
  Datei sonst beim Speichern ueberschreibt.
- **Spielstand bei Tests:** [z. B. Der Spielstand des Nutzers darf bei
  Testlaeufen geloescht werden / muss gesichert werden. Einstellungen wie
  die Lautstaerke bleiben erhalten.]

### 1.5 Ordnerstruktur

Leitprinzip: Das Projekt soll fuer einen Menschen ohne tiefe
Programmierkenntnisse nachvollziehbar sein. Sprechende Ordnernamen, flache
Struktur, klare Zustaendigkeiten.

```
res://
  _inbox/        # Ablage fuer neue Assets und Notizen, wird von der KI geleert (siehe 1.7)
  scenes/        # Szenen, nach Bereich unterteilt
  scripts/       # Skripte, gespiegelt zur Szenenstruktur
  graphics/      # Grafiken (Unterordner siehe 1.7), Quellen in graphics/source/
  audio/         # Musik (music/), Soundeffekte (sfx/), Quellen in audio/source/
  fonts/         # Schriften mit Lizenzdatei
  data/          # Datendateien (Werte, Level-Listen, Test-Szenarien)
  dialogues/     # Texte, die im Spiel angezeigt werden (je Sprache ein Unterordner)
  tools/         # Hilfsskripte ausserhalb des Spiels, von der Engine ignoriert
  addons/        # Editor-Plugins (eigener Code: Aseprite-Sync, siehe 1.8; Baukasten, siehe 2.9)
```

Angelegt am 01.11.2026. Git speichert keine leeren Ordner; deshalb liegt in
noch leeren Ordnern eine leere Datei `.gitkeep`, die entfernt werden kann,
sobald echte Dateien darin liegen. `_inbox/` und `tools/` enthalten eine
`.gdignore`, damit die Engine sie ignoriert. Da es nur eine Sprache
(Englisch) gibt, liegen die Spieltexte direkt in `dialogues/` ohne
Sprach-Unterordner.

**Globale Systeme (Autoloads):**

| Name | Datei | Aufgabe |
| --- | --- | --- |
| `Upgrades` | `scripts/autoload/upgrades.gd` (Klasse `TimeShifterUpgrades`) | Freigeschaltete Upgrades des Time Shifters (2.3); bleiben beim Neustart des Levels erhalten |
| `LevelFlow` | `scripts/autoload/level_flow.gd` | Levelfolge aus `data/level_order.tres`, Wechsel zum naechsten Level mit Abblenden (2.9) |
| `SaveGame` | `scripts/autoload/save_game.gd` | Spielstand speichern und laden, Fortschrittsmarken, Testmodus (2.7) |
| `DevMenu` | `scripts/autoload/dev_menu.gd` | Entwickler-Menue (F1), Teleport, Schalter "Unverwundbar" (1.9); nur im Debug-Build aktiv |

**Kollisionsebenen:**

| Ebene | Name | Wer liegt darauf |
| --- | --- | --- |
| 1 | `world` | Terrain (Tiles), feste Hindernisse, fliegende Plattformen, Werfer, Trefferflaechen, Tueren |
| 2 | `player` | Professor (prueft Kollision mit Ebenen 1 und 3); Lichtschranken und Gefahren erkennen diese Ebene |
| 3 | `projectile` | Projektile (Professor kann darauf stehen; prueft Ebene 1 fuer den Aufprall); Lichtschranken erkennen diese Ebene |

Bauprinzip:

- Skripte und Spielelemente in kleinen, logischen Teilen.
- Jede Datei hat eine klar umrissene Aufgabe.
- Einzelne Teile sollen sich aendern lassen, ohne das ganze Projekt zu
  verstehen.

### 1.6 Konventionen

**Sprache:**

- **Englisch** ist alles, was im Projekt einen Namen bekommt: Ordner,
  Dateien, Szenen, Nodes, Skripte, Klassen, Variablen, Funktionen,
  Konstanten, Signale und Daten-Schluessel (IDs). Ebenso alle Texte im
  Spiel und die Commit-Nachrichten.
- **Deutsch** bleiben die Projektdokumentation und Code-Kommentare.
  Entwuerfe fuer Spieltexte duerfen auf Deutsch entstehen; im Spiel stehen
  sie frei uebersetzt auf Englisch (Wortwitz und Ton erhalten).
- Namen der Figuren im Code: Professor = `professor`.

**Code (Engine-Konventionen):**

- Dateinamen und Ordner: `snake_case`
- Variablen und Funktionen: `snake_case`
- Klassen und Node-Namen: `PascalCase`
- Konstanten: `CONSTANT_CASE`
- Private Member: fuehrender Unterstrich (`_internal_counter`)
- Signale: Vergangenheitsform (`jump_started`)

**Kennungen (IDs):** [z. B. Fortschrittsmarken, Text-IDs, Level-IDs:
englisch, `snake_case`, Muster `<bereich>_<was>`]. Einmal vergebene IDs
werden nicht umbenannt, weil Spielstaende und Datendateien darauf verweisen.

**Doku:**

- Festlegungen bekommen ein Datum, wenn es spaeter darauf ankommt
  ("festgelegt am TT.MM.JJJJ").
- Jeder Abschnitt kann eine Liste **Offene Punkte** haben; erledigte Punkte
  werden entfernt.
- [Schreibweise, z. B. Umlaute als ae/oe/ue in Doku und Code-Kommentaren]

### 1.7 Assets

**Ablage (`_inbox/`)**

1. Der Nutzer legt neue Assets aller Art (Grafiken, Musik, Sounds,
   Schriften) oder Notizen als `.md` einfach in `_inbox/` ab. Dateinamen und
   Unterordner sind egal.
2. Auf Zuruf ("Sortiere die Ablage") verschiebt die KI jede Datei in den
   passenden Zielordner und benennt sie nach der Konvention unten um.
   Notizen pflegt sie in die Doku ein (inklusive Aufgabenliste) und loescht
   sie danach.
3. Danach ist `_inbox/` wieder leer.
4. Die KI meldet, was wohin verschoben und wie umbenannt wurde.

Technisch: `_inbox/` enthaelt eine `.gdignore` (die Engine ignoriert den
Ordner, es entstehen keine verwaisten Import-Dateien), sein Inhalt wird
nicht in Git versioniert. Ist unklar, was eine Datei darstellt oder wohin
sie gehoert, fragt die KI nach; die Datei bleibt so lange liegen. Bereits
verwendete Assets werden nur nach Absprache verschoben oder umbenannt, dann
mit allen Verweisen.

**Zielordner**

| Asset-Art | Zielordner |
| --- | --- |
| Figuren-Sprites und Animationen | `graphics/sprites/<character>/` |
| Gegner | `graphics/sprites/enemies/` |
| Feste Objekte | `graphics/sprites/objects/` |
| Aufhebbare Gegenstaende | `graphics/sprites/items/` |
| Tilesets | `graphics/tilesets/` |
| Hintergruende | `graphics/backgrounds/` |
| UI-Grafiken | `graphics/ui/` |
| Musik | `audio/music/` |
| Soundeffekte | `audio/sfx/` |
| Schriften | `fonts/` |

**Namenskonvention**

- Nur Kleinbuchstaben, `snake_case`, keine Leerzeichen oder Sonderzeichen.
- [Englische], sprechende Namen nach dem Muster
  `<type>_<name>_<variant>_<number>`; unnoetige Teile entfallen.
- Nummern immer zweistellig: `_01`, `_02`.
- Animationen als Streifen (Sprite Sheet) enden auf `_sheet`.

| Asset-Art | Muster | Beispiel |
| --- | --- | --- |
| Figuren-Sprite | `<character>_<action>` | `hero_run_sheet.png` |
| Gegner | `enemy_<name>_<action>` | `enemy_slime_walk_sheet.png` |
| Objekt | `object_<name>_<state>` | `object_door_closed.png` |
| Gegenstand | `item_<name>` | `item_key.png` |
| Tileset | `tileset_<theme>` | `tileset_forest.png` |
| Hintergrund | `background_<theme>_<layer>` | `background_forest_sky.png` |
| UI | `ui_<element>` | `ui_cursor.png` |
| UI-Button | `ui_button_<name>_<state>` (`normal`, `hovered`, `pressed`) | `ui_button_play_normal.png` |
| Musik | `music_<place_or_mood>` | `music_title.ogg` |
| Soundeffekt | `sfx_<event>_<number>` | `sfx_jump_01.wav` |
| Schrift | `font_<name>` (Lizenz daneben: `font_<name>_license.txt`) | `font_pixel.ttf` |

**Grafikstil (verbindlich)**

- **Farbpalette (strikt, festgelegt am 04.11.2026): Resurrect 64**
  (https://lospec.com/palette-list/resurrect-64), 64 Farben. Dateien:
  `graphics/palettes/resurrect_64.hex` (Liste) und `resurrect_64.gpl`
  (zum Laden in Aseprite). **Im Spiel gibt es keine anderen Farben.** Das
  gilt fuer alle Sprites und Grafiken, die die KI erstellt, und fuer jede
  Farbe, die im Code oder in Szenen gesetzt wird (Hintergrund, UI, Schrift,
  Effekte, Zeitblase). Pruefung: `tools/check_palette.gd` (siehe 1.8)
  meldet jedes Pixel in `graphics/` ausserhalb der Palette; die KI fuehrt es
  nach jeder neuen oder geaenderten Grafik aus.
- Ausnahme (festgelegt am 04.11.2026): Die **Zeitblase** darf
  halbtransparent sein; die dabei auf dem Bildschirm entstehenden
  Mischfarben sind erlaubt. Die Ausgangsfarben kommen trotzdem aus der
  Palette. Umsetzung voraussichtlich als Shader. Das gilt auch fuer die
  Farben, die die chromatische Aberration des geplanten Blasen-Shaders
  erzeugt (siehe 2.3, Darstellung der Zeitblase, 10.11.2026).
- Ausnahme (festgelegt am 29.11.2026, Wunsch des Nutzers): Die weisse
  Flaeche der **Sprechblasen** ist leicht durchscheinend (Deckkraft
  `bubble_fill_alpha` in `data/speech_settings.tres`, 0,75), damit sie
  weniger vom Level verdeckt. Rand, Spitze und Text bleiben deckend; nur
  die Mischfarben der Flaeche mit dem Hintergrund sind erlaubt (2.8).
- Feste Grundfarben: [Hintergrund, Schrift, Umriss, Hervorhebung].
- Stilregeln: [Lichtrichtung, Umrissfarbe, Abstufungen je Material,
  Verlaeufe ja/nein].
- Bewegung: [z. B. Stauchen und Dehnen beim Springen und Landen].

**Quelldateien (verbindlich):** Die Quelle ist die Datei des
Grafikprogramms (z. B. `.aseprite` in `graphics/source/`), das PNG wird
daraus erzeugt und nie direkt bearbeitet. Export mit Aseprite ohne Fenster:
`Aseprite -b graphics/source/<name>.aseprite --save-as <zielordner>/<name>.png`.
Ablauf fuer den Nutzer: Quelle oeffnen, aendern, speichern, der KI Bescheid
geben. Neue `.aseprite`-Dateien der KI enthalten die Palette Resurrect 64
bereits als Sprite-Palette.

Platzhalter-Grafiken: `tileset_placeholder` (drei Tiles: Boden-Oberseite,
Boden-Fuellung, Block), `professor_placeholder` (16 x 32, ein Bild ohne
Animation, schaut nach rechts, nicht mehr verwendet) und
`object_flying_platform_placeholder` (64 x 16) und
`object_light_barrier_emitter_placeholder` (16 x 16, Linse zeigt nach rechts,
seit Schritt 12a blau), `object_deadly_laser_emitter_placeholder` (16 x 16,
dunkles Gehaeuse mit gelben Warnstreifen, grosse rote Linse rechts),
`object_scrap_heap_placeholder` (32 x 48: oben der Haufen 32 x 24 mit
Zahnrad, Rohr, Spule, Feder und Glasroehre, unten die Reste),
`object_level_exit_placeholder` (64 x 64: links geschlossene Schiebetuer
32 x 64 mit Lampenfeld und Warnstreifen, rechts offen),
`object_elevator_placeholder` (64 x 80: Fahrstuhltuer mit Etagenanzeige,
rechts Keycard-Leser),
`object_electric_floor_placeholder` (16 x 32, zwei Bilder uebereinander),
`object_clone_station_placeholder` (48 x 80),
`object_projectile_placeholder` (64 x 32, Spitze rechts),
`object_projectile_launcher_placeholder` (32 x 48, Muendung rechts),
`ui_time_stage_icons` und `ui_dither_dark` dienen nur zum Testen und
werden mit der echten Grafik (Schritt 19) ersetzt.

**Professor-Sprite (vom Nutzer, 05.11.2026, aktualisiert 09.11.2026;
wird ueber den Aseprite-Sync automatisch exportiert, siehe 1.8):**
`graphics/source/professor.aseprite` (Rahmen 64 x 64, Figur ca. 30 x 57 px,
also gut 3,5 Tiles hoch; 17 Frames: Tag `Idle` = Frames 1-4, Tag `Run` =
Frames 5-12, Tag `Jump` = Frames 13-17, Stand 11.11.2026). Die Ebenen ausser
`charakter` sind Hilfsebenen des Nutzers; der Export nimmt, was beim
Speichern sichtbar ist (siehe 1.8). Exportiert als
Streifen `professor_sheet.png` (`Aseprite -b graphics/source/professor.aseprite
--sheet graphics/sprites/professor/professor_sheet.png --sheet-type
horizontal`), eingebunden ueber `professor_sprite_frames.tres` (Animationen
`idle`, `run`, `jump`, Bilddauern wie in Aseprite). Laufanimation am Boden
ab 10 px/s, sonst Idle.

**Sprunganimation geschwindigkeitsgesteuert (Wunsch des Nutzers,
11.11.2026):** Die 5 Bilder von `jump` werden nicht nach Zeit abgespielt,
sondern vom Animator (`scripts/player/professor_animator.gd`, Kind-Node
`Animator` im Professor) gewaehlt:

| Bild (im Tag, ab 0) | Wann | Steuerung |
| --- | --- | --- |
| 0 Absprung | direkt nach dem Absprung, `takeoff_time` lang (0,1 s); der Sprung selbst startet sofort beim Druecken | Zeit |
| 1 Steigen | steigt schneller als `apex_speed` | Geschwindigkeit |
| 2 Hoehepunkt | langsamer als `apex_speed` (120 px/s), kurz vor und nach dem hoechsten Punkt | Geschwindigkeit |
| 3 Fallen | faellt schneller als `apex_speed` | Geschwindigkeit |
| 4 Landung | nach dem Aufsetzen, `landing_time` lang (0,1 s), dann Idle bzw. Laufen | Zeit |

Faellt er ohne Sprung von einer Kante, gibt es kein Absprungbild (er beginnt
mit dem Hoehepunkt-Bild).

**Verworfen (11.11.2026):** Ein verzoegerter Absprung (erst das
Absprung-Bild am Boden, dann der Sprung) wurde ausprobiert und vom Nutzer
wieder verworfen, weil sich die Steuerung dadurch indirekt anfuehlt. Der
Sprung startet sofort beim Druecken; das Absprung-Bild erscheint direkt
nach dem Abheben.

**Entwurf der Sprung-Bilder (11.11.2026):** Auf Wunsch hat die KI in einer
Kopie der Arbeitsdatei des Nutzers (`character_mad_inventor_jump_entwurf.aseprite`,
im Aseprite-Ordner des Nutzers, nicht im Repo) die 5 Sprung-Bilder entworfen:
aus dem aufrechten Laufbild zusammengesetzt (Ducken, Strecken mit Arm nach
vorn oben, Beine angezogen mit Arm nach vorn, Fallen mit Arm hoch, Ducken),
Hilfsebenen (Kopf, Hand, Fuss) passend ausgefuellt. Der Nutzer uebernimmt bzw.
ueberarbeitet daraus, was ihm gefaellt. Alle Werte und die Bildnummern stehen in
`data/professor_animation.tres` (Skript
`scripts/player/professor_animation_settings.gd`), dazu `run_min_speed`.
Bei einem vollen Sprung (Start ca. 550 px/s) steht das Hoehepunkt-Bild mit
120 px/s etwa 0,13 s. Die
Fuesse stehen in Zeile 62 des Rahmens. **Festgelegt am 07.11.2026:** Die
Figur bleibt in dieser Groesse; Kollision, Bewegung, Zeitblase und Level
sind darauf abgestimmt (siehe 2.2, 2.9). Neue Figuren-Sprites sollten im
selben Massstab entstehen.

**Audio (verbindlich)**

- Stil: Retro-Synthesizer (8/16 Bit), werkstattig-mechanisch, eher leise
  und weich; Hintergrund-Ambient je Hintergrund-Thema.
- Soundeffekte entstehen mit `tools/make_sfx.py` (reines Python, ohne
  Zusatzpakete; erzeugt alle WAVs in `audio/sfx/` neu: `python
  tools/make_sfx.py`).
- Musik entsteht mit `tools/make_music.py` (seit v0.62): laeuft im Python
  von Blender (numpy und OGG-Vorbis-Encoder sind dort dabei): `blender -b
  --factory-startup --python tools/make_music.py -- [IDs]`. Kleiner
  Sequenzer mit Akkorden und Melodien als Text, Instrumente aus Obertoenen
  und FM, Schlagzeug aus Rauschen, Hall per Faltung; alle Songs sind
  nahtlose Schleifen (`audio/music/*.ogg`, 44,1 kHz Stereo, 112 kbit/s).
  Eigene Songs des Nutzers: Datei nach `audio/music/` und Eintrag in
  `data/music.json` aendern (ID bleibt).
- Musik-Technik: `data/music.json` (ID -> Name, Datei, Lautstaerke);
  `Sound.play_music(id)` mit Ueberblendung (gleicher Song laeuft weiter),
  `Sound.stop_music()`. Titel = Song 1, Intro = 2, Level = Auswahl
  "music" im Inspector des Levels (Auto = nach Hintergrund-Thema: Werkstatt
  3, Fabrik 4, Chemie 7, Elektro 5, Magnet 8, Quanten 5), End-Comic = 9,
  Fahrstuhl und Abspann = 6.
- **Einheitlicher Musik-Stil (festgelegt am 26.11.2026, Wunsch des
  Nutzers):** Alle Songs haben einen aehnlichen Vibe: Tueftelspiel,
  Geschicklichkeit, ein Hauch Lo-Fi, entspannt, raetselhaft, geheimnisvoll.
  Das gilt auch fuer Intro und End-Comic. Einzige Ausnahme ist die
  Fahrstuhlmusik im Abspann (Song 6), die bleibt, wie sie ist. Umsetzung
  (seit v0.72): 78 bis 90 BPM, Jazz-Akkorde (Nonen, Septimen), Lo-Fi-Kette
  ueber `lofi()` im Generator, gleicher Zielpegel (-21 dB, in
  `data/music.json` alle -4 dB). Jeder Song behaelt sein Erkennungszeichen
  (Uhr-Ticken, Marimba, Werkstatt-Klonk, Spieluhr). Der Generator nutzt je
  Song einen eigenen Zufall (Startwert 2026 + ID), ein Song klingt also
  gleich, egal welche anderen mit erzeugt werden; die Songs 6 bis 8 wurden
  dafuer nicht neu geschrieben.
- Lo-Fi (seit v0.64): Der Generator kennt je Song `humanize` (Schlaege
  leicht ungenau), `lowpass` (Hoehen gedaempft), `wow` (Band-Leiern, ganze
  Schwingungen je Schleife), `crackle` (Vinyl-Knistern) und `target_db`.
  Der Generator ist im Klang reproduzierbar; OGG-Dateien unterscheiden sich
  beim Neuschreiben trotzdem in den Bytes (zufaellige Stream-Kennung). Nur
  geaenderte Songs committen. Bei offenem Spielmenue oder Time-Shifter-Bedienfeld klingt die Musik
  gedaempft (Tiefpass auf dem Bus `Music`).
- Technik: Autoload `Sfx` (`scripts/autoload/sfx.gd`) mit Tabelle
  `data/sfx.json` (ID -> Dateien, Lautstaerke, Tonhoehen-Streuung,
  Schleife, Bus). Busse `SFX`, `Ambient`, `Music`
  (`default_bus_layout.tres`). Aufruf im Code immer ueber die statische Klasse `Sound`
  (`scripts/autoload/sound.gd`; Autoload-Namen kennen Klassen mit
  class_name im Testmodus nicht): `Sound.play(id)`, `Sound.play_at(id, pos)`
  (raeumlich), `Sound.loop(id, parent, time_source)` (Dauerton; Tonhoehe
  folgt der Zeitblase), `Sound.play_ambient(id)` (Ueberblendung).
  Lautstaerken nur in `data/sfx.json` aendern.
- Lautstaerke: im Spielmenue (Esc, 2.5) einstellbar, Voreinstellung gesamt
  50 %, Effekte/Umgebung/Musik 100 %; `Sfx.set_volume(bus, 0..1)`.
- Menue-Klick `ui_click`: mechanische Tastatur (tiefer "thock" plus Klacken).
- **Songs mit fester ID:** Jeder Song hat eine Nummer und einen Namen.
  "Song 1", "Lied 1" oder "Theme 1" meint immer denselben Song. IDs werden
  nie neu vergeben.

  | ID | Name | Datei | Wo | Charakter |
  | --- | --- | --- | --- | --- |
  | 1 | Time Shifter | `music_01_time_shifter.ogg` | Titelbildschirm | Lo-Fi, c-Moll, 78 BPM, leise tickende Uhr, Spieluhr-Arpeggio, geheimnisvoll, 98 s |
  | 2 | Pizza on the Line | `music_02_pizza_on_the_line.ogg` | Intro-Comic | Lo-Fi, F-Dur, 84 BPM, gezupfte Akkorde, Vibraphon/Spieluhr, verspielt mit einem Hauch Geheimnis, 46 s |
  | 3 | Tinkering | `music_03_tinkering.ogg` | Level mit Thema Werkstatt | Lo-Fi, G-Mixolydisch, 84 BPM, gemuetlich, Marimba, leiser Metall-Klonk als Backbeat, 91 s |
  | 4 | Clockwork Lab | `music_04_clockwork_lab.ogg` | Thema Fabrik | Lo-Fi, d-Dorisch, 88 BPM, leises Uhrwerk-Tick-Tack, gezupftes Arpeggio, raetselhaft, 87 s |
  | 5 | Quantum Climb | `music_05_quantum_climb.ogg` | Themen Elektro, Quanten | Lo-Fi, a-Moll, 90 BPM, weich pumpende Flaeche, Spieluhr-Arpeggio, etwas mehr Schwung, 85 s |
  | 6 | Going Down (with Pizza) | `music_06_going_down.ogg` | Ende und Abspann (Fahrstuhl) | B-Dur, Bossa nova, 120 BPM, Fahrstuhlmusik, 64 s |
  | 7 | Coffee Break Circuits | `music_07_coffee_break_circuits.ogg` | Thema Chemie (Auto) bzw. frei waehlbar | Lo-Fi, C-Dur, 80 BPM, E-Piano mit Septimen/Nonen, Boom-Bap, Vinyl, entspannt tuefteln, 96 s |
  | 8 | Late Night Lab | `music_08_late_night_lab.ogg` | Thema Magnet (Auto) bzw. frei waehlbar | Lo-Fi, Es-Dur, 72 BPM, gedaempfte Gitarre, E-Piano, Rimshot, Vinyl, nachts im Labor, 107 s |
  | 9 | The Keycard | `music_09_keycard.ogg` | End-Comic (bis der Fahrstuhl kommt) | Lo-Fi, g-Moll nach B-Dur, 80 BPM, Spieluhr, geheimnisvoll-warm, 48 s |

- Soundeffekte und wo sie klingen (IDs aus `data/sfx.json`):
  - Professor: `step` (3 Varianten, hohles Metallrohr, seit v0.72 etwas
    weniger metallisch: kuerzerer Ausklang, dumpfer; beim Aufsetzen des
    Fusses in der Laufanimation), `jump`, `land`,
    `land_hard` (ab 700 px/s Fallgeschwindigkeit), `death`; Klonstation
    `spawn`; Ausgang `exit_door`; Levelwechsel `transition`.
  - Time Shifter: `panel_open`/`panel_close`, `stage_slow`/`stage_fast`/
    `stage_normal`, Dauerton `bubble_slow_loop`/`bubble_fast_loop`,
    Radius-Drehknopf `knob_tick`, Cursor `cursor_tick`.
  - Bausteine: Plattform `platform_loop`, Lichtschranke `barrier_beep`,
    Laser `laser_warn`/`laser_on`/`laser_loop`, Elektroboden
    `electric_loop`, Werfer `launcher_fire`, Geschoss `projectile_loop`/
    `projectile_hit`, Aufprallschalter `impact_switch`, Tuer `door_open`/
    `door_close`, Zeitschalter `timer_loop`/`timer_ring`, Pendel
    `pendulum_swoosh`, Magnet `magnet_loop`, Dampf `steam_hiss`, Fahrstuhl
    `elevator_denied`/`elevator_ding`, Schrott `scrap_pickup`, Upgrade
    `upgrade`; `coin` liegt bereit (noch keine Muenzen im Spiel).
  - Texte und Menues: Sprechblase `speech_blip` (3 Varianten),
    `ui_hover`, `ui_click`, Comic `page_flip`.
  - Comic-Bilder (seit v0.79, Wunsch des Nutzers: mehr Immersion): Jedes
    Bild in Intro und Ende spielt beim Erscheinen einen kurzen Sound (bis
    3 s) passend zum Bild. Kennung = Praefix + Panelname
    (`comic_intro_s1_left` ... `comic_intro_s4_right`, `comic_ending_e1` ...
    `comic_ending_e3`; Praefix `PANEL_SOUND` im Skript). Fehlt eine
    Kennung, bleibt das Bild still: Fahrstuhl e4 (hat sein `elevator_ding`)
    und Intro s4 links (Professor erschrickt; Nutzer: kein passender Sound).
    Inhalt: s1 links Hoerer, Waehlscheibe, Sprechblasen-Plopp; s1 rechts
    Telefonklingel, Hoerer ab, Stift; s2 Schweissen; s3 links Aufheulen,
    Zapp, Funken; s3 rechts Lieferwagen mit Hupe; s4 rechts Knopf,
    Ding-Dong, Grillen; s4 links still; e1
    Nacht, Grillen, Karton; e2 links Karte ziehen, zwei Piepser; e2 rechts
    Bestaetigung, Tuer gleitet auf; e3 Lotusfloete abwaerts, "Boing".
    Erzeugt in `tools/make_sfx.py` (`build_comic`, eigener Zufall).
  - Ambient je Hintergrund-Thema: `ambient_workshop`, `ambient_factory`,
    `ambient_chemical`, `ambient_electro`, `ambient_magnet`,
    `ambient_quantum` (Titel, Intro, Ende ohne Ambient).
  - Dauertoene laufen mit der Zeitblase (Tonhoehe = Zeitfaktor).

**Dateiformate:** Grafiken `.png`, Musik `.ogg` (klein, gut als Schleife),
Soundeffekte `.wav` (kurz, ohne Verzoegerung), Schriften `.ttf`/`.otf`.
Andere Formate: Die KI weist darauf hin und fragt nach.

### 1.8 Werkzeuge

**Programme auf dem Rechner des Nutzers**

Konkrete Pfade auf dem Rechner stehen nur in `CLAUDE.local.md` (nicht im
Repo, siehe 1.12).

| Programm | Version | Pfad | Wie die KI es nutzt |
| --- | --- | --- | --- |
| Godot | 4.8-dev6, mit Konsolenfassung | siehe `CLAUDE.local.md` | Headless-Testlaeufe, Editor oeffnen, Export |
| Git | 2.54 | Standardinstallation | Versionsverwaltung |
| GitHub CLI (`gh`) | 2.103 | Standardinstallation | Pull Requests, Repo-Abfragen; angemeldet als Nidrakon |
| Blender | 5.1 | siehe `CLAUDE.local.md` | 3D-Modelle per Python-Skript ohne Fenster erzeugen, Vorschau rendern, als `.glb` exportieren (falls 3D) |
| Aseprite | 1.3.18 | siehe `CLAUDE.local.md` | Pixelart per Skript bzw. Kommandozeile, Export der Quellen nach PNG (falls Pixelart) |
| [Musikprogramm] | [Version] | [Pfad] | [z. B. Projekt rendern] |

**Hilfsskripte im Projekt (`tools/`)**

| Skript | Aufgabe | Aufruf |
| --- | --- | --- |
| `check_palette.gd` | Prueft alle PNGs in `graphics/` auf Farben ausserhalb von Resurrect 64 (Rueckgabe 0 = OK); Ordner mit `.gdignore` (nicht im Spiel) werden uebersprungen | `godot --headless --path . --script tools/check_palette.gd` (Konsolenfassung von Godot) |
| `run_tests.sh` | Fuehrt alle automatischen Tests aus `tests/` headless aus (optional danach Exporte); sichert echten Spielstand und Einstellungen und schreibt sie zurueck, falls ein Test sie aendert | `GODOT=<Godot-Konsole> bash tools/run_tests.sh [export] [test_name ...]` |
| `make_sfx.py` | Erzeugt alle Soundeffekte (`audio/sfx/`) | `python tools/make_sfx.py [name ...]` |
| `make_music.py` | Erzeugt alle Songs (`audio/music/`), laeuft in Blender | `blender -b --factory-startup --python tools/make_music.py -- [IDs]` |

**Automatische Tests (seit v0.62 im Repo, Ordner `tests/`)**

- Jeder Test ist ein Skript `tests/test_*.gd` (`extends SceneTree`), gibt
  je Pruefung `PASS`/`FAIL` und am Ende `Fehler: N` aus. Tests setzen immer
  `SaveGame.test_mode = true` und benutzen nur Test-Dateien
  (`savegame_test.json`, `settings_test.cfg`), nie den echten Spielstand.
- Der Ordner ist vom Export ausgeschlossen (`exclude_filter` in
  `export_presets.cfg`).
- Hintergrund: Bis v0.61 lagen die Tests nur im temporaeren Ordner der KI
  und gingen am 22.11.2026 verloren; dabei loeschte eine veraltete
  Testfassung den echten Spielstand. Deshalb liegen sie jetzt im Repo, und
  der Runner schuetzt Spielstand und Einstellungen.

**Aseprite-Sync (09.11.2026, Wunsch des Nutzers)**

Der Nutzer zeichnet direkt in der Aseprite-Datei und sieht das Ergebnis
sofort im Spiel, ohne dass jemand von Hand exportiert.

- **Editor-Plugin** `addons/aseprite_sync/` (eigener Code, keine fremde
  Erweiterung). Einschalten unter Projekt > Projekteinstellungen > Plugins
  ("Aseprite Sync", Haken bei Aktiviert). Es prueft jede Sekunde, ob eine der
  Aseprite-Dateien aus `data/aseprite_sync.cfg` gespeichert wurde, und dann:
  Export als Sheet-PNG plus JSON (Bildpositionen, Dauern, Tags) ueber die
  Aseprite-Kommandozeile, neu einlesen, SpriteFrames neu aufbauen. Jeder Tag
  wird eine Animation (Name klein geschrieben), Bilddauern wie in Aseprite,
  Richtung vorwaerts / rueckwaerts / hin und zurueck. Ausgeblendete Ebenen
  (Hilfsebenen) kommen nicht ins Bild. Von Hand: Projekt > Werkzeuge >
  "Aseprite: Sync now".
- **Pfad zu Aseprite:** Editor-Einstellung `aseprite_sync/aseprite_path`
  (lokal, nicht im Repo). Ist sie leer, sucht das Plugin an den ueblichen
  Installationsorten (Programme-Ordner, Steam).
- **Live im laufenden Spiel:** Beim Debug-Start aus dem Editor legt das
  DevMenu `scripts/dev/sprite_hot_reload.gd` an. Er bemerkt einen neuen
  Export (JSON geaendert), liest Sheet und Daten direkt von der Festplatte und
  tauscht die Animationen aller betroffenen Figuren aus, auch nach einem
  Level-Neustart. Im Export-Build ist das aus.
- Gemeinsamer Code: `scripts/tools/aseprite_sync.gd` (`AsepriteSync`).
- Weitere Figuren: Abschnitt in `data/aseprite_sync.cfg` ergaenzen
  (`source`, `sheet`, `frames`, optional `play_once`).
- `play_once`: Animationen, die einmal laufen und auf dem letzten Bild stehen
  bleiben; ebenso Tags, bei denen in Aseprite "Repeat" gesetzt ist. Alle
  anderen laufen in Schleife. Beim Professor derzeit leer (der Sprung wird
  vom Animator Bild fuer Bild gesetzt).
- `layers` (optional): nur diese Ebenen exportieren, egal ob sie beim
  Speichern sichtbar sind. **Beim Professor bewusst nicht gesetzt**
  (Wunsch des Nutzers, 11.11.2026): Exportiert wird, was beim Speichern
  sichtbar ist, auch eingeblendete Hilfsebenen, damit der Nutzer sie zum
  Testen im Spiel sieht. Folge: Mit eingeblendeten Hilfsebenen meldet
  `check_palette.gd` halbtransparente Pixel im Sheet. Vor einem Release
  die Datei mit ausgeblendeten Hilfsebenen speichern.
- **Eigene Arbeitsdatei ausserhalb des Projekts:** In
  `data/aseprite_sync.local.cfg` (in `.gitignore`, nur auf dem Rechner)
  im selben Abschnitt `source` mit dem vollen Pfad setzen. Das Plugin
  beobachtet dann diese Datei und kopiert sie bei jedem Export nach
  `graphics/source/...` ins Projekt, damit das Repo den aktuellen Stand hat.
  Beim Nutzer eingerichtet (09.11.2026): seine Datei
  `character_mad_inventor.aseprite` im eigenen Aseprite-Ordner.
- Animationen, die das Spiel benutzt, muessen als Tag existieren: `Idle`,
  `Run`, `Jump` (Professor). Neue Tags sind sofort als Animation vorhanden, werden
  aber erst abgespielt, wenn der Code sie benutzt.

### 1.9 Entwickler-Werkzeuge (Testen ohne Durchspielen)

> **Ausfuellhinweis:** Frueh einplanen, spaetestens wenn das Spiel mehr als
> ein paar Minuten lang ist. Sonst muss man fuer jeden Test von vorn
> spielen.

Nur beim Start aus dem Editor (Debug-Build) aktiv, im exportierten Spiel
nicht vorhanden.

**Stand (Schritt 8, 07.11.2026):** Autoload `DevMenu`
(`scripts/autoload/dev_menu.gd`). Vorhanden: F1-Menue mit "Invulnerable:
ON/OFF" (bleibt auch nach Neustart des Levels an), "Restart level" und der
Level-Auswahl (listet automatisch alle Szenen aus `scenes/levels/` und
`scenes/test/`, scrollt); Teleport per Strg + Linksklick (auch bei
geschlossenem Menue). Exportierte Builds sind Release-Builds, dort ist alles
abgeschaltet. Seit Schritt 14: "Unlock all upgrades" und "Reset upgrades"
(wirken sofort, Schrotthaufen im Level passen sich an). Seit Schritt 16:
"Main menu" (Titelbildschirm), Liste der Test-Szenarien (Klick laedt
Spielstand und Level, danach Testmodus; die Titelzeile zeigt dann
"TEST MODE") und "Save state as scenario" (legt aus dem aktuellen Stand
`data/dev_scenarios/saved_<datum_zeit>.json` an, mit Level, Position des
Professors und Spielstand; Datei danach gern sinnvoll umbenennen). Das
Menue hat zwei Spalten (links Schalter und Aktionen, rechts Szenarien und
Level), nutzt nur Palettenfarben; Texte englisch direkt im Code (kein Teil
des Spiels).

- **F1** oeffnet das Entwickler-Menue (Spiel pausiert). Im fertigen
  Release-Build fuer den Jam ist es deaktiviert.
- **Direkter Einstieg in ein beliebiges Level.**
- **Alle Time-Shifter-Upgrades freischalten** (siehe 2.3).
- **Test-Szenarien:** gespeicherte Spielzustaende, die per Klick geladen
  werden, so als haette man bis dahin selbst gespielt (alle Marken,
  Levelzustaende, Figuren, Inventar), mit Startpunkt im Level. Die Liste
  scrollt.
- **Testmodus:** Nach dem Laden eines Szenarios wird in eine eigene
  Testdatei gespeichert; der echte Spielstand bleibt unberuehrt.
- **Teleport:** Strg + Linksklick setzt die Figur an die Mausposition.
- **Unverwundbar** (Schalter).
- **Time markers** (Schalter, Standard aus, 09.11.2026): Objekte in der
  Zeitblase farbig umranden. Nur zum Testen; im fertigen Spiel gibt es keine
  Umrandung (das Menue ist im Export aus).
- **Sprung zur Levelauswahl / ins Hauptmenue.**
- **Aktuellen Stand als Szenario speichern.**
- [Weitere, z. B. Clip-Aufnahme fuer Abspann oder Trailer]

**Szenario-Dateien** (`data/dev_scenarios/<kennung>.json`):

```json
{
	"name": "[Anzeigename]",
	"order": 10,
	"based_on": "[andere_kennung]",
	"scene": "res://scenes/levels/[level].tscn",
	"marker": "[NodeName des Startpunkts]",
	"position": [x, y],
	"save": { "upgrades": [], "flags": [] }
}
```

`based_on` baut auf einem anderen Szenario auf (Ketten wie "Anfang ->
Mitte -> vor dem Boss"); `marker` ist der Name eines Knotens im Level und
uebersteht Umbauten besser als feste Koordinaten. `position` (optional,
Weltkoordinaten) gilt, wenn kein `marker` gesetzt ist; ohne beides startet
der Professor an der Klonstation. Beim Zusammenfuehren mit `based_on`
werden Listen im Spielstand (Upgrades, Marken) vereinigt, alles andere
nimmt den Wert des Szenarios selbst.

| Kennung | Name | Stand |
| --- | --- | --- |
| `new_game` | New game | frischer Spielstand, erstes Beispiel-Level |
| `level_03` | Level 3 (placeholder) | Platzhalter Level 3 |
| `level_04` | Level 4, rocket ride (placeholder) | Platzhalter Level 4 (Raketen-Fahrt) |
| `level_05` | Level 5, lasers and magnet (placeholder) | Platzhalter Level 5, mit Upgrade Radius |
| `sandbox_all_upgrades` | Sandbox, all upgrades | Sandbox mit Radius und Form |

Mit jedem Schritt, der einen neuen Spielabschnitt baut, legt die KI ein
passendes Szenario an.

### 1.10 Feste Bezeichnungen (Glossar)

Begriffe, mit denen Nutzer und KI sich verstaendigen. Wird etwas
umbenannt oder umnummeriert, steht der alte Name hier mit dabei.

| Begriff im Gespraech | Bedeutung / Name im Code |
| --- | --- |
| Professor | Die Spielfigur, verrueckter Erfinder (`professor`) |
| Time Shifter | Die Zeitmaschine, die der Professor traegt, mit Bedienfeld (`time_shifter`) |
| Zeitblase, Blase, Sphaere | Der Bereich um den Professor, in dem die Zeit veraendert ist (`time_bubble`) |
| Zeitstufe | Langsam, normal oder schnell (siehe 2.3) |
| Bedienfeld | Das grosse Reglerfeld des Time Shifters, erscheint bei gehaltener Shift-Taste |
| "Kupplung" | Shift-Taste halten: Bedienfeld einblenden, Spiel pausiert |
| Schrotthaufen | Fundstelle, mit der der Professor den Time Shifter um eine Funktion erweitert (Upgrade) |
| Klonstation | Checkpoint am Anfang jedes Levels (siehe 2.6) |
| Trefferflaeche, Schalter | Wird von einem Projektil ausgeloest und sendet ein Signal (`impact_switch`, siehe 2.4) |
| Zeitschaltuhr | Countdown zwischen Ausloeser und Zielen (`time_switch`, siehe 2.4) |
| Toedlicher Laser | Strahl zwischen zwei Sendern im Takt an und aus, toetet bei Beruehrung (`deadly_laser`, Schritt 12a, siehe 2.4) |
| Wandhinweis | Aufgemalte Taste(n) mit Wort an der Hintergrundwand, Baustein fuer das Tutorial (`wall_hint`, Schritt 16a, siehe 2.9) |
| Rohre | Tileset mit Rohren, automatisch verbindend, Vorder- und Hintergrund (`tileset_pipes`, Ebenen `PipesFront`/`PipesBack`, siehe 2.9) |
| Dampfaustritt | Dampfwolken im Takt, Deko (`steam_vent`, siehe 2.9) |
| Wand- und Bodenelemente | Feste Bloecke zum Hineinziehen: Boden, Wand, Block, Steg (`terrain_block`, siehe 2.9) |
| Fahrstuhl | Steht in der Werkstatt; zu Beginn nicht nutzbar (Keycard "geroestet"), am Ende faehrt der Professor damit nach unten (`elevator`, siehe 3.5) |
| E-Anzeige | Tastenkappe "E" ueber einem Objekt, mit dem der Professor gerade interagieren kann (`Interactable`, siehe 2.9) |
| Werkstatt | Erstes Level mit dem Tutorial, ganz unten im Labor (`level_01`) |
| Level | Einzelner, abgeschlossener Abschnitt; durchnummeriert `level_01`, `level_02` ... bis zum letzten (seit 13.11.2026 keine Bereiche mehr) |
| Ausgang | Schiebetuer am Ende eines Levels, fuehrt zum naechsten Level der Reihenfolge (`level_exit`, siehe 2.9) |
| Level-Vorlage | Szene `level_base`, von der jedes Level erbt (siehe 2.9) |
| Sandbox | Grosses Testlevel zum Ausprobieren und Debuggen (`scenes/test/sandbox.tscn`, frueher Testlevel), ueber F1 oder F6 erreichbar; gehoert dem Nutzer zum Experimentieren |

### 1.11 Game Jam: Game Off 2026

Das Spiel ist ein Beitrag zur **Game Off 2026** (veranstaltet von GitHub und
Lee Reilly): https://itch.io/jam/game-off-2026. Teilnahme auf itch.io ist
erfolgt (Konto "nidrakon").

**Termine (deutsche Zeit, MEZ):**

| Was | Wann |
| --- | --- |
| Start und Bekanntgabe des Themas | 01.11.2026, 22:37 |
| **Abgabeschluss** (Repo gepusht und Spiel auf itch.io eingereicht) | **01.12.2026, 22:37** (= 13:37 PST) |
| Ende der Abstimmung | 01.01.2027, 22:37 |

**Thema:** **SHIFT**

Bezug zum Thema: ueber "Time Shift". Der Bezug ist eher indirekt, und
Zeitmanipulation ist in Jams verbreitet; die lokale, formbare Blase macht den
Ansatz eigenstaendiger. Damit der Bezug eindeutig wird:

- Das Geraet heisst **Time Shifter**.
- Bedienung ueber die **Shift-Taste** als "Kupplung" wie beim Gangschalten
  (siehe 2.2).
- Option: sichtbare Farb- bzw. Pixelverschiebung innerhalb der Blase.
  Geplant (10.11.2026) als Shader mit Wobble und chromatischer Aberration,
  siehe 2.3, Darstellung der Zeitblase.

**Regeln:**

- Spiel waehrend des Novembers bauen; Programmiersprache, Engine und
  Bibliotheken sind frei waehlbar.
- Der Quellcode liegt in einem **oeffentlichen GitHub-Repo** und muss vor dem
  Abgabeschluss gepusht sein.
- Abgabe ueber die Jam-Seite auf itch.io. Danach koennen andere Beitraege
  gespielt und bewertet werden.
- KI-Werkzeuge sind nicht verboten. Im Abgabeformular wird abgefragt, ob KI
  genutzt wurde; das wird wahrheitsgemaess angegeben (Entwicklung mit
  Claude Code). Der Hinweis steht auch in der `README.md`.
- Fremde Assets nur mit passender Lizenz, aufgefuehrt in den Credits der
  `README.md`.

**Bewertungskategorien:** Overall, Gameplay, Graphics, Audio, Innovation,
Theme Interpretation. Daraus folgt: Thema sichtbar umsetzen, und Grafik und
Ton nicht vernachlaessigen.

**Zeitplanung:** Der Umfang wird bewusst klein gehalten. Eine spielbare
Fassung soll frueh stehen; die letzten Tage vor dem Abgabeschluss sind
Puffer fuer Feinschliff, Export und Store-Seite, nicht fuer neue Features.

### 1.12 Datenschutz (strikte Vorgabe)

Festgelegt am 01.11.2026, gilt fuer die gesamte Entwicklung. Das Repo ist
oeffentlich; alles, was dort landet (auch die Git-Historie), ist dauerhaft
fuer jeden sichtbar.

**Verboten in allen veroeffentlichten Inhalten:**

- echter Name (auch Vor- oder Nachname allein), Initialen mit Bezug zur Person
- E-Mail-Adressen, Telefonnummern, Postanschriften
- Wohnort, Arbeitgeber, Alter, Geburtsdatum, Fotos oder sonstige persoenliche
  Details
- Zugangsdaten, Tokens, Schluessel
- lokale Pfade, Benutzernamen des Rechners und andere Angaben zum System des
  Nutzers

**Gilt fuer:** Code und Kommentare, Doku, Datendateien, Assets (auch
Metadaten, z. B. Autor-Feld in Grafik- oder Audiodateien), Screenshots,
Credits, Commit-Nachrichten, Autor-Angaben der Commits, Branch-Namen, Pull
Requests, Issues und die itch.io-Seite.

**Umsetzung:**

- Einzige erlaubte Kennung ist das Pseudonym **Nidrakon** (GitHub, itch.io,
  Credits).
- Git-Autor ist "Nidrakon" mit der GitHub-noreply-Adresse.
- Rechnerspezifisches (z. B. Programmpfade) steht nur in `CLAUDE.local.md`,
  die per `.gitignore` vom Repo ausgeschlossen ist.
- Exporte mit Debug-Informationen und Godot-Ordner `.godot/` kommen nicht ins
  Repo.
- Vor jedem Commit prueft die KI die Aenderungen auf persoenliche Daten.
  Landet doch etwas im Repo, meldet die KI das sofort, statt es still zu
  ueberschreiben, weil es in der Git-Historie erhalten bleibt.

---

## Kapitel 2: Spielmechaniken

### 2.1 Gameplay Loop

1. Level beginnt an der Klonstation (Checkpoint, Spielstand wird
   gespeichert).
2. Der Spieler erkennt Hindernisse und Raetsel (Projektile, Pendel,
   Plattformen, Timer ...).
3. Mit gehaltener Shift-Taste oeffnet er das Bedienfeld (Spiel pausiert)
   und stellt Zeitstufe und Form der Blase ein.
4. Er nutzt die Blase beim Laufen und Springen, um Objekte zu bremsen, zu
   beschleunigen oder zu synchronisieren.
5. Er erreicht den Ausgang, das naechste Level liegt weiter oben. Unterwegs
   erweitern Schrotthaufen den Time Shifter um neue Funktionen.

Wichtige Eigenschaften des Loops:

- Linear, von ganz unten im Labor Etage fuer Etage nach oben.
- Tod fuehrt zurueck an den Anfang des aktuellen Levels (siehe 2.6).
- Keine Begrenzung der Blase durch Energie oder Abklingzeit; die
  Herausforderung kommt allein aus dem Leveldesign.

### 2.2 Steuerung

Status: vorlaeufig festgehalten, kann sich noch aendern.

| Aktion | Eingabe-Aktion im Projekt | Tastatur / Maus | [Controller] | [Touch] |
| --- | --- | --- | --- | --- |
| Nach links laufen | `move_left` | A | [ ] | [ ] |
| Nach rechts laufen | `move_right` | D | [ ] | [ ] |
| Springen | `jump` | Leertaste | [ ] | [ ] |
| Interagieren (seit Schritt 16a) | `interact` | E (physische Taste) | [ ] | [ ] |
| Bedienfeld des Time Shifters ("Kupplung") | `time_shifter_panel` | Shift gedrueckt halten | [ ] | [ ] |
| Regler im Bedienfeld bedienen | (Maus-Eingabe auf die Regler) | Maus | [ ] | [ ] |
| Zeitstufe per Mausrad (Wunsch des Nutzers, 09.11.2026) | (Mausrad bei offenem Bedienfeld) | Shift + Rad hoch = schneller, Shift + Rad runter = langsamer | [ ] | [ ] |
| Zeitstufe per Taste (seit v0.84, fuer Touchpads) | (Tasten bei offenem Bedienfeld) | Shift + W oder Pfeil hoch = schneller, Shift + S oder Pfeil runter = langsamer | [ ] | [ ] |
| Spielmenue (seit v0.61) | `pause` | Esc (physische Taste) | [ ] | [ ] |

- **Shift als "Kupplung":** Solange Shift gehalten wird, erscheint das
  Bedienfeld gross in der Bildschirmmitte, und das Spiel im Hintergrund ist
  pausiert. Ohne Shift ist das Bedienfeld ausgeblendet.
- Im normalen Spiel zeigt ein kleines Symbol oben links die aktuelle
  Zeitstufe (umgesetzt in Schritt 6). Die Blase selbst ist in der Spielwelt
  immer sichtbar.
- **Interagieren (E):** z. B. am Fahrstuhl in der Werkstatt; dann erscheint
  eine Sprechblase des Professors (siehe 2.9 Tutorial, 3.5). Steht der
  Professor bei einem solchen Objekt, schwebt darueber eine Tastenkappe "E".
- Offen: Belegung von W und S (bisher nur "WASD" genannt).
- Die vorlaeufigen Tasten 1 / 2 / 3 aus Schritt 5 sind mit Schritt 6
  entfallen.

Tasten werden als physische Tasten belegt (gleiche Position auf deutscher
und englischer Tastatur).

**Spielgefuehl (Schritt 25, seit v0.60)**

Baustein "Feel" am Professor (`scripts/player/professor_feel.gd`), Werte in
`data/game_feel.tres` (im Inspector aenderbar):

- Squash und Stretch: Beim Absprung streckt sich die Figur, beim Landen
  wird sie je nach Fallgeschwindigkeit gestaucht und federt zurueck.
- Gewicht: Harte Landung (ab 700 px/s Fallgeschwindigkeit) bremst kurz ab
  (`professor.slow_down`), der Boden bebt (Kamerawackeln je nach
  Fallhoehe), dazu mehr Staub und ein dumpferer Landungs-Sound.
- Staubwoelkchen beim Absprung, beim Landen und beim scharfen
  Richtungswechsel (`DustPuff`, nur Palettenfarben).
- Tod und Einsammeln: kurzer Hitstop (Spiel friert Sekundenbruchteile
  ein) und Wackeln.
- Kein Vorausblick und kein Zoom der Kamera (am 14.11.2026 auf Wunsch des
  Nutzers wieder entfernt, sah nicht gut aus).
- Landung seit v0.61 nur halb so stark (Stauchung und Wackeln), mehr Staub.
- Schritt-Sound genau beim Aufsetzen des Fusses: Bilder 3 und 7 im Tag Run
  (Aseprite-Bild 8 und 12), einstellbar in `data/professor_animation.tres`
  (`run_step_frames`). Klang: hohles Metallrohr ("klonk"), seit v0.72
  etwas weniger metallisch (Wunsch des Nutzers).

Werte der Bewegung (Datendatei `data/professor_movement.tres`, im Inspector
aenderbar; Skript `scripts/player/movement_settings.gd`):

| Gruppe | Wert | Standard |
| --- | --- | --- |
| Laufen | Hoechstgeschwindigkeit | 200 px/s (12,5 Tiles/s), vom Nutzer auf die Laufanimation abgestimmt (09.11.2026) |
| Laufen | Beschleunigung am Boden / Abbremsen / in der Luft | 1500 / 2000 / 1100 px/s² |
| Springen | Sprunghoehe (gehalten) | 96 px (6 Tiles); tatsaechlich ca. 100 px durch die Berechnung in Physik-Schritten |
| Springen | Zeit bis zum hoechsten Punkt | 0,35 s |
| Springen | Fallen schneller als Steigen | Faktor 1,6; hoechste Fallgeschwindigkeit 1000 px/s |
| Springen | Kleiner Sprung (Taste beim Steigen losgelassen) | Steiggeschwindigkeit x 0,6 (ca. 59 px hoch) |
| Sprunghilfen | Coyote Time / Sprungpuffer | 0,10 s / 0,12 s |

Die Werte vom 09.11.2026 (Lauftempo, Steigzeit, Fallgeschwindigkeit,
kleiner Sprung) hat der Nutzer selbst eingestellt; sie sind auch die
Standardwerte im Skript.

Die Schwerkraft wird aus Sprunghoehe und Steigzeit berechnet. Fuer das
Leveldesign: Vom Boden erreichbar sind Kanten bis 5 Tiles (80 px) Hoehe;
4 Tiles Hoehenunterschied werden im Test sicher geschafft.

Koerper (Kollision) des Professors: 18 x 50 px, Unterkante an den Fuessen
(Figur 30 x 57; Haare und Arme ragen etwas ueber die Kollision hinaus, das
ist gewollt nachsichtig). Die Werte wurden am 07.11.2026 an die Groesse des
echten Sprites angepasst (vorher Platzhalter 16 x 32 mit 56 px Sprung und
100 px/s).
Offen: Laufanimation so abstimmen, dass der aufgesetzte Fuss nicht rutscht
(mit dem echten Sprite, Schritt 19).

### 2.3 Kernmechanik: Time Shifter und Zeitblase

Der Professor traegt den Time Shifter bei sich. Er erzeugt eine Blase
(Sphaere) um den Professor, in der die Zeit fuer die Umgebung langsamer
oder schneller laeuft. Der Professor selbst wird **nicht** beeinflusst.

**Bedienfeld (Regler):**

- **Zeitregler mit Anzeige** (Optik aehnlich einer Tankanzeige): drei feste
  Stufen: langsam (links), normal (Mitte), schnell (rechts). Nicht
  stufenlos.
- **Cursor auf dem Oszilloskop (ersetzt seit 11.11.2026 die beiden
  Schieberegler):** in x und y beweglich; streckt die Sphaere zum Ei in
  Richtung des Cursors (jede Richtung, auch schraeg). So kann die Blase vom
  Professor weg in eine Richtung zeigen.
- **Drehregler:** Radius der Sphaere.
- **Oszilloskop-Anzeige:** zeigt im XY-Modus als Lissajous-Figur die
  aktuelle Form der Sphaere (Kreis bzw. Ei). Die Figur pulsiert oder
  rotiert je nach Zeitstufe langsamer oder schneller.

**Freischalten (festgelegt):** Vier Stellgroessen koennen fummelig werden,
deshalb werden die Regler schrittweise freigeschaltet. Der Professor findet
Schrotthaufen, mit denen er den Time Shifter verbessert und eine neue
Funktion erhaelt. Sie liegen frei platziert, jeweils kurz bevor ein Level die
neue Funktion braucht (nicht an Bereichsgrenzen gebunden). Zu Beginn fehlen
der Cursor zur Formung der Sphaere noch.

**Freischalt-Reihenfolge (seit v0.65, Wunsch des Nutzers):**

- Level 1 und 2: Time Shifter ganz gesperrt (Shift oeffnet nichts, keine
  Zeitanzeige oben links, Blase bleibt normal).
- Level 3: Schrotthaufen "Time Shifter" (`upgrade_time_shifter`) am Anfang:
  Bedienfeld und Stufe "langsam". Auf dem Zeitregler sitzt ueber "schnell"
  noch eine verschraubte Abdeckplatte.
- Level 4: nur langsam; Radius und Form noch gesperrt.
- Level 5: Schrotthaufen "schnell" (`upgrade_fast`) am Anfang.
- Level 8: Schrotthaufen "Form" am Anfang. Level 9 (seit v0.81, Wunsch
  des Nutzers): Schrotthaufen "Radius" am Anfang. Vorher bleibt die Blase
  beim kleinsten Radius (`radius_min`, seit v0.82 40 statt 32 px, damit sie
  eine Rakete unter dem Professor ueberall erfasst, auch an der Spitze; Test
  `tests/test_ride_bubble.gd`; `TimeBubble.is_radius_unlocked()`),
  danach laesst sich mit dem Drehregler die volle Groesse (bis 80 px) nutzen.
- Technik: `TimeShifterUpgrades.Upgrade` = RADIUS, SHAPE, FAST,
  TIME_SHIFTER (nur hinten anhaengen); `TimeBubble.is_stage_unlocked()`
  sperrt die Stufen, `TimeShifterPanel.is_unlocked()` das Bedienfeld.
  Jedes Level hat im Inspector `required_upgrades`: Upgrades aus frueheren
  Leveln, die beim Start still eingebaut werden (Level 4 und 5: Time
  Shifter, Level 6: Time Shifter und schnell), damit F6 im Editor und alte
  Spielstaende passen.
- Zwei Einblendungen kurz hintereinander: die zweite wartet, bis die erste
  weg ist.
- **Hinweise im Bedienfeld (seit v0.86, Wunsch des Nutzers):** Nach jedem
  Upgrade zeigt im Bedienfeld ein gelber Kasten mit blinkendem Pfeil auf das
  neue Steuerelement ("NEW! ..."), bis es das erste Mal benutzt wurde: Time
  Shifter bis zur ersten Stufe "langsam", schnell bis zur ersten Stufe
  "schnell", Form bis zur ersten Cursor-Bewegung, Radius bis zum ersten
  Drehen. Immer nur ein Hinweis auf einmal. Erledigt = Fortschrittsmarke
  `tip_done_<kennung>` im Spielstand. Klasse `UpgradeTips`
  (`scripts/ui/upgrade_tips.gd`, vom Bedienfeld in `Controls` erzeugt),
  Texte `tip_<kennung>` in `dialogues/upgrades.json`. Test
  `tests/test_upgrade_tips.gd`.

**Upgrades (umgesetzt in Schritt 14, 12.11.2026):**

- Von Anfang an da: Zeitregler (langsam, normal, schnell) und die Anzeige des
  Oszilloskops. Freischaltbar: **Radius** (Drehregler) und **Form** (Cursor
  auf dem Oszilloskop). Die Reihenfolge legt das Leveldesign fest: Jeder
  Schrotthaufen hat im Inspector `upgrade` (Radius oder Form).
- Gesperrte Regler: Statt des Drehreglers sitzt eine Abdeckplatte mit vier
  Schrauben und leerem Einbauschlitz im Gehaeuse; auf dem Oszilloskop fehlt
  der Cursor (die Form wird trotzdem angezeigt). Beide reagieren dann nicht
  auf die Maus; die Blase bleibt beim Startradius bzw. Kreis.
- **Schrotthaufen** (`scenes/objects/scrap_heap.tscn`, Skript
  `scripts/objects/scrap_heap.gd`): Node unten in der Mitte (auf den Boden
  stellen), 32 x 24 px, funkelt (gelb-weisses Kreuz an wechselnden Stellen).
  Beruehrt der Professor ihn, wird das Upgrade sofort eingebaut (keine
  Taste noetig), Funken fliegen, vom Haufen bleiben Reste. Signal
  `collected(upgrade)`. Ist das Upgrade schon da, liegen von Anfang an nur
  die Reste.
- **Einblendung** (`scripts/ui/upgrade_message.gd`): Kasten oben in der
  Mitte, Ueberschrift "TIME SHIFTER UPGRADE", Name und Bedienhinweis, 5 s
  lang (Spielzeit), dann weg. Texte in `dialogues/upgrades.json` (englisch,
  Kennungen `upgrade_radius`, `upgrade_shape`). Damit die Datei im Export
  landet, steht `dialogues/*.json` im Include-Filter beider Export-Vorlagen.
- Globales System `Upgrades` (Autoload): `has()`, `unlock()`,
  `unlock_all()`, `reset()`; fuer den Spielstand (Schritt 16) `get_ids()` und
  `set_ids()` mit festen Kennungen. Die Upgrades bleiben beim Neustart des
  Levels (Tod) erhalten.
- In der Sandbox: Schrotthaufen "Radius" auf der Stufe (x = 224), "Form" auf
  Block 1 (x = 352), dazwischen der Laser.

**Regeln der Zeitblase:**

- Die Blase ist dauerhaft aktiv; auf Stufe "normal" ist sie faktisch aus.
- Keine Begrenzung durch Energie, Abklingzeit o. Ae. Die Level werden so
  gestaltet, dass sie trotzdem anspruchsvoll sind.
- Ein Objekt wird beeinflusst, sobald es die Blase beruehrt (es muss nicht
  vollstaendig drin sein).
- Zusammenhaengende Objekte (z. B. ein Pendel) werden als Ganzes
  beeinflusst.
- Empfehlung: beeinflusste Objekte sichtbar markieren (z. B. farbiger
  Schimmer). Festgelegt am 09.11.2026: keine farbige Umrandung im fertigen
  Spiel (nur als Test-Option, siehe 2.3 Umsetzung). Sichtbar wird die
  Wirkung kuenftig ueber den Blasen-Shader (siehe unten).

**Darstellung der Zeitblase als Shader (geplant, festgelegt am 10.11.2026):**

Die Blase wird spaeter nicht mehr als farbiger Kreis gezeichnet, sondern als
Shader, der das Bild innerhalb ihres Bereichs leicht verzerrt.

- **Effekt:** kleiner Wobble, als wuerde man durch Wasser oder eine
  gekruemmte Glasscheibe schauen.
- **Bereich:** nur innerhalb von Radius bzw. Form der Blase (auch bei der
  Eiform durch den Formregler).
- **Farben:** zusaetzlich eine leichte chromatische Aberration (Rot-Gruen-
  bzw. Rot-Blau-Verschiebung der Farbkanaele wie bei alten 3D-Brillen). Die
  dabei entstehenden Farben ausserhalb von Resurrect 64 sind erlaubt
  (Ausnahme Zeitblase, 1.7). Passt zur Themen-Option "Farb- bzw.
  Pixelverschiebung" (1.11).
- **Stellschrauben:** Staerke von Verzerrung und Farbverschiebung als
  Parameter, um zu experimentieren.
- **Tempo (festgelegt):** Der Wobble passt zur Zeitstufe: langsam = traege,
  schnell = hektisch, auf "normal" kaum sichtbar.
- Ersetzt den bisherigen farbigen Kreis (siehe Umsetzung unten). Die Farben
  langsam / normal / schnell bleiben fuer Bedienfeld und Symbol.
- **Umgesetzt (Schritt 19b, 13.11.2026):** Shader
  `scripts/time_bubble/time_bubble_lens.gdshader` auf einer Flaeche
  (`Lens`, Polygon2D) in der Form der Blase (folgt Radius und Eiform). Er
  liest das Bild dahinter (Bildschirm-Textur), verschiebt es pixelgenau in
  Wellen (Wobble) und verschiebt rot und blau gegeneinander (chromatische
  Aberration). Der Professor wird danach gezeichnet und bleibt unverzerrt.
  Die farbige Flaeche entfaellt (`draw_fill`, Standard aus); der duenne
  Rand in der Farbe der Stufe bleibt, damit die Form auch auf "normal"
  erkennbar ist.
- **Stellschrauben** (`data/time_bubble_settings.tres`, Gruppe "Shader
  (Linse)"): `lens_enabled`, `wobble_strength` (1,5 px), `wobble_scale`
  (0,08), `aberration` (1 px), `lens_strength_normal` (0,2 = auf "normal"
  kaum sichtbar), Tempo je Stufe `wobble_speed_slow` 1,2 /
  `wobble_speed_normal` 2 / `wobble_speed_fast` 9 (Bogenmass pro Sekunde).
- **Ueberarbeitet (14.11.2026, Wunsch des Nutzers):** auffaelliger und je
  Stufe ein eigener Effekt. Der Shader kennt die genaue Form (Radius,
  Spitze, Richtung) und damit den Abstand zum Rand.
  - Langsam (zaehfluessig): Woelbung zur Mitte, grosse traege Ringwellen,
    Farbverschiebung, kuehler Schimmer.
  - Schnell (hektisch): zitternde Bildzeilen, Unschaerfe nach aussen,
    starke Rot-Blau-Trennung, warmer Schimmer.
  - Rand (Seifenblase): Das Bild wird zur Randlinie hin gezogen, darauf ein
    duenner, schillernder Regenbogen-Film. Der farbige Kreis entfaellt
    (`draw_outline`, Standard aus).
  - **Auf "normal" ist die Blase ganz unsichtbar** (kein Shader, kein Rand;
    Wunsch des Nutzers, 14.11.2026). Sichtbar nur bei langsam und schnell.
  - Einstellungen (Gruppe "Shader (Linse)", Untergruppen Langsam, Schnell,
    Rand): `slow_wobble` 4, `slow_bulge` 10, `slow_aberration` 2,
    `slow_speed` 1,5; `fast_jitter` 3, `fast_blur` 10, `fast_aberration` 4,
    `fast_speed` 14; `rim_pull` 6, `rim_width` 0,16, `rim_film` 0,55,
    `rim_strength_normal` 0,35, `rim_strength_active` 1, `normal_speed` 1.
    Die alten Werte (`wobble_strength` usw.) sind entfallen.

**Werte** (Datendatei `data/time_bubble_settings.tres`, im Inspector
aenderbar; Skript `scripts/time_bubble/time_bubble_settings.gd`):

| Wert | Standard |
| --- | --- |
| Tempo auf Stufe langsam / schnell | x 0,3 / x 2,0 |
| Radius beim Start / kleinster / groesster | 80 / 32 / 80 px (groesster bis 12.11.2026: 128) |
| Groesste Streckung (Laenge des Eis) | 2-mal der Durchmesser (`stretch_max`; bis 12.11.2026: 2,5) |
| Einrasten des Cursors an den Mittellinien | 8 % des Wegs (`stretch_snap`) |
| Farbe langsam / normal / schnell | `4d9be6` (Blau) / `c7dcd0` (Hellgrau) / `fb6b1d` (Orange) |
| Deckkraft Flaeche / Rand / Rand auf "normal" | 0,12 / 0,7 / 0,25 |

**Formregler (umgesetzt in Schritt 13, 11.11.2026):**

- **Verhalten (festgelegt am 11.11.2026):** einseitig strecken, als Ei in
  Richtung des Cursors. Cursor in der Mitte = Kreis. Cursor rechts: Das Ei
  streckt sich nach rechts vom Professor weg, die linke Kante bleibt beim
  Radius. Cursor in der Ecke (z. B. x = y = 1): Ei schraeg nach rechts
  unten. Verformen und Verschieben stecken damit im Cursor.
- **Eiform (Wunsch des Nutzers, 11.11.2026):** Der breite Teil liegt um den
  Professor, der schmale zeigt nach aussen. Hinten ein Halbkreis mit dem
  Radius um den Professor, vorn eine halbe Ellipse bis zur Spitze (gleiche
  Breite am Uebergang, also ohne Knick).
- **Cursor statt Schieberegler (Wunsch des Nutzers, 11.11.2026):** Die
  beiden Schieberegler sind entfallen. Auf dem Oszilloskop sitzt ein
  Fadenkreuz-Cursor (offenes Quadrat in `fbb954` mit gestrichelten Linien in
  `9e4539` quer ueber den Bildschirm). Klicken oder Ziehen auf dem
  Bildschirm setzt ihn; der Rand des Cursor-Bereichs (6 px innerhalb des
  Bildschirms) ist volle Streckung. Nahe den Mittellinien rastet jede Achse
  einzeln ein.
- Rechnung: Staerke a = Laenge des Cursor-Vektors (hoechstens 1, die Ecken
  zaehlen also wie die Seitenmitten), Richtung = Richtung des Vektors.
  Abstand der Spitze vom Professor = Radius x (1 + 2a x (stretch_max - 1)).
  Beruehrung: Umriss als Polygon (64 Punkte) gegen das Rechteck des Objekts.
- **Drehregler:** Radius, 32 bis 80 px (12.11.2026 auf die untere Haelfte
  des alten Bereichs begrenzt, groesser war zu gross; die Skala umfasst den
  neuen Bereich, der Startradius 80 steht damit am rechten Anschlag).
  Bedienung "magnetisch": Klicken bzw. Maustaste halten, der Zeiger dreht
  sich zur Maus (links unten = kleinster, oben = Mitte, rechts unten =
  groesster Radius). Zeigt die Maus in die Luecke unten, bleibt er am
  naeheren Anschlag. Die Maus darf beim Ziehen den Regler verlassen.
- Rechtsklick setzt zurueck (auf dem Oszilloskop: Cursor in die Mitte;
  auf dem Drehregler: Startradius).
- **Oszilloskop:** gruene Leuchtspur auf dunklem Raster zeigt die Form der
  Blase relativ zum Professor (kleines Kreuz, immer in der Bildschirmmitte).
  Fester Massstab (12.11.2026): Die Spitze des groesstmoeglichen Eis
  (groesster Radius, volle Streckung) reicht vom Kreuz gerade bis an den
  Rand, jede Form ist also immer vollstaendig zu sehen. Der Kreis mit
  Startradius hat etwa 23 px Radius. Der Leuchtpunkt laeuft je nach Zeitstufe langsamer oder schneller um
  (0,25 / 0,7 / 2 Umlaeufe pro Sekunde), auch bei pausiertem Spiel.
- Die Blase im Spiel zeichnet sich als Ei; Objekte werden erfasst, sobald
  sie das Ei beruehren.
- Beim Neustart des Levels ist die Blase wieder ein Kreis mit Startradius
  (wie die Zeitstufe, die auf "normal" zurueckgeht).
- Drehregler und Cursor werden seit Schritt 14 ueber Schrotthaufen
  freigeschaltet (siehe Upgrades oben).

**Zusammenspiel:** Jedes Objekt aus 2.4 reagiert auf die Blase; die
Formregler erlauben, gezielt nur einzelne Objekte zu erfassen.

**Umsetzung (Schritt 5, 05.11.2026):**

- Die Blase ist ein Node `TimeBubble` im Professor (Mitte des Professors).
  Sie zeichnet sich selbst: auf "normal" nur ein schwacher Rand, sonst
  halbtransparente Flaeche und Rand in der Farbe der Stufe. Sie liegt vor
  den Levelobjekten, aber hinter dem Professor.
- Alles, was auf die Blase reagiert, bekommt den Baustein `TimeAffected`
  (Kind-Node, `scripts/time_bubble/time_affected.gd`) mit der Flaeche des
  Objekts (`bounds`). Er prueft jeden Physik-Schritt, ob diese Flaeche die
  Blase beruehrt (Rechteck gegen Kreis bzw. seit Schritt 13 Ei, rein
  rechnerisch, ohne Physik-Ebene), und stellt `time_scale` bereit. Das
  Objekt rechnet mit `delta * time_scale`.
- **Pixelgenau (seit v0.63, Wunsch des Nutzers):** Die Blase wirkt erst, wenn
  sie die sichtbaren Pixel eines Objekts beruehrt. `TimeAffected` holt den
  Umriss aus den nicht transparenten Pixeln des Sprites (Geschwister-Node
  "Sprite", aktuelles Bild, mitgedreht und gespiegelt; Requisiten aus dem
  Atlas), der Laser nutzt einen 5 px breiten Streifen entlang des Strahls,
  Magnet und Dampf ihr gezeichnetes Rechteck (mitgedreht). Die Blase prueft
  Polygon gegen Polygon (`TimeBubble.overlaps_polygon`).
- **Schalter je Baustein (seit v0.63, Wunsch des Nutzers):** Jeder
  Zeit-Baustein hat im Inspector die Gruppe "Time Shifter" mit
  `time_shifter` (aus = laeuft immer im normalen Tempo). Beim
  Projektil-Werfer getrennt: `time_shifter` (Takt des Werfers) und
  `projectile_time_shifter` (seine Raketen). Technisch: `TimeAffected.active`.
- Markierung: Beeinflusste Objekte bekommen einen 1-px-Rahmen in der Farbe
  der Stufe (Palettenfarbe, nicht halbtransparent). **Nur zum Testen**
  (festgelegt am 09.11.2026): Standard aus, einschaltbar im F1-Menue
  ("Time markers"); im fertigen Spiel nie sichtbar.
- Zeitstufe umschalten (Schritt 6): Shift halten oeffnet das Bedienfeld
  (`scenes/ui/time_shifter_panel.tscn`), das Spiel pausiert. Der
  **Zeitregler** sieht aus wie eine Tankanzeige: Bogen aus drei Stuecken
  (links blau = langsam, oben grau = normal, rechts orange = schnell), aussen
  je ein Symbol (1, 2, 3 Pfeile), rote Nadel. Mit der Maus auf einen Bereich
  klicken oder die Nadel ziehen; die gewaehlte Stufe leuchtet, die anderen
  sind abgedunkelt, die Nadel schwenkt hin. Shift loslassen: Bedienfeld
  weg, Spiel laeuft mit der neuen Stufe weiter.
- Alternativ (09.11.2026): Shift + Mausrad hoch = eine Stufe schneller,
  Shift + Mausrad runter = eine Stufe langsamer; an den Enden bleibt die
  Stufe stehen (kein Umlauf). Wirkt ueberall im Fenster, die Maus muss nicht
  ueber dem Regler sein.
- **Mehr Eingaben fuer die Zeitstufe (seit v0.84, Review):** Browser melden
  Shift + Mausrad oft als waagrechtes Scrollen; deshalb zaehlt auch das
  waagrechte Rad (links = schneller, rechts = langsamer). Fuer Touchpads
  zusaetzlich die physischen Tasten W / Pfeil hoch (schneller) und S / Pfeil
  runter (langsamer), solange Shift gehalten wird. Eine Stelle:
  `TimeShifterPanel.stage_step()` (Skript hat jetzt `class_name
  TimeShifterPanel`). Die Wandhinweise in Level 3 und 5 zeigen
  "SHIFT + WHEEL DOWN / S" bzw. "SHIFT + WHEEL UP / W". Test
  `tests/test_polish.gd`.
- Das Bedienfeld wird 2-fach gezeichnet (448 x 288 px) und im Code mit
  Palettenfarben gemalt (`scripts/ui/time_gauge.gd`). Der Hintergrund wird
  mit einem Rastermuster (`ui_dither_dark.png`, jedes zweite Pixel dunkel)
  abgedunkelt statt mit Transparenz, damit keine Mischfarben entstehen.
- Aufbau seit Schritt 13: Node `Controls` (440 x 152, 2-fach gezeichnet,
  mittig) mit Zeitregler links, Oszilloskop mit Cursor (152 x 152) und
  Drehregler rechts. Skripte in `scripts/ui/`: `time_gauge.gd`,
  `oscilloscope.gd`, `radius_knob.gd`; gemeinsamer Look in
  `panel_style.gd`. Das Mausrad mit Shift bleibt fuer die Zeitstufe.
- **Gehaeusebild (seit v0.70, 26.11.2026):** Unter den Reglern liegt das
  Bild `graphics/ui/ui_time_shifter_housing.png` (gruene Metallplatte mit
  Kabeln, erzeugt vom Nutzer mit Retro Diffusion; Quelle
  `graphics/source/ui_time_shifter_housing.aseprite`, im Aseprite-Sync).
  Seit v0.80 ist es 440 x 184 gross: Die Platte wurde nach oben verlaengert,
  darauf sitzt ein Messingschild "TIME SHIFTER 3000" ueber die ganze Breite,
  von der KI in 2-fach vergroesserter 5x7-Pixelschrift gesetzt (Entwurf vom
  Nutzer so abgenommen). `Controls` ist entsprechend 440 x 184, die Regler
  sitzen 32 px tiefer.
  Node `Housing` in `Controls`, um 10 px nach rechts versetzt, damit die
  Platte mittig sitzt. Die drei Regler haben den Schalter `draw_frame`; ist
  er aus, zeichnen sie kein eigenes Gehaeuse, sondern nur die beweglichen
  Teile in die Fenster des Bilds:
  - Zeitregler im Anzeigefenster (104 x 80). Alle Masse skalieren mit der
    Fenstergroesse, die Symbole bleiben 16 x 16.
  - Oszilloskop auf dem Glas (73 x 67). Raster und Glas kommen aus dem
    Bild, der Massstab richtet sich nach der kuerzeren Seite.
  - Drehknopf mit `knob_radius` 10 in der runden Fassung.
  - Die Abdeckplatten fuer gesperrte Regler sind weiter grau und im Code
    gezeichnet.
  Liefert der Nutzer ein neues Gehaeusebild mit anderen Fenstern, muessen
  die Positionen in `time_shifter_panel.tscn` angepasst werden.
- **Symbol im Spiel** (`scenes/ui/time_stage_indicator.tscn`): kleines Feld
  oben links mit dem Symbol der Stufe in ihrer Farbe.
- Symbole: `graphics/ui/ui_time_stage_icons.png` (48 x 16, drei weisse
  Symbole); sie werden im Code mit Palettenfarben eingefaerbt (weiss x Farbe
  = genau diese Farbe).
- Jedes Level braucht beide UI-Szenen (spaeter Teil der Level-Vorlage,
  Schritt 15).

Offene Punkte:

- Genaue Reihenfolge der Upgrades.
- Risiken der Regel "Beruehrung genuegt": Die Blase wirkt effektiv groesser
  (relevant bei grossen Projektilen dicht beieinander), moegliches Flackern
  an der Grenze. Alternative: nur den Mittelpunkt pruefen.
- Feinschliff von Steuerung und Bedienfeld.

### 2.4 Spielobjekte, die auf die Zeitblase reagieren

**Projektil**

- Gross, etwa so gross wie der Professor; toedlich bei seitlicher
  Beruehrung.
- Der Professor kann daraufspringen und mitfliegen (Transportplattform).
- Kann Schalter bzw. Oberflaechen treffen und einen elektrischen Impuls
  ausloesen.
- Mitfliegen und Beschleunigen: Man fliegt schneller, reagiert selbst aber
  normal schnell; Chance und Gefahr zugleich.
- Raetselidee Synchronisation: Zwei Projektile muessen gleichzeitig zwei
  Schalter treffen (z. B. fuer eine Tuer). Eines startet frueher oder ist
  schneller und muss verlangsamt werden. Die Formregler helfen, nur ein
  Projektil in die Blase zu nehmen. Empfehlung: kleines Toleranzfenster
  (ca. 0,5 s).
- Levelidee Projektilwand: Projektile fliegen horizontal auf allen Hoehen.
  In der Blase werden sie langsamer, die anderen fliegen weiter, so entsteht
  eine Luecke. Die verlangsamten Projektile bleiben toedlich, koennen aber
  als Trittsteine dienen. Eine exzentrische Blase kann Richtung Wand
  geschoben werden.
- Umgesetzt (Schritt 9, 08.11.2026): `scenes/objects/projectile.tscn`,
  64 x 32 px, fliegt nur waagrecht und verschwindet beim Aufprall auf Ebene 1
  (Tiles, Plattformen, Werfer) oder nach `max_distance`. Oberseite begehbar,
  man fliegt mit. Die Seiten sind toedlich (Kind-Node `SideHazard`, 4 px
  Abstand zu Ober- und Unterkante). Der Stoss von unten ist **nicht**
  toedlich. Wer gerade oben stand, hat 0,15 s Schonzeit, damit das
  Herunterlaufen an der Kante nicht sofort toetet.
- Wichtig beim Erzeugen per Code (Fehler behoben am 09.11.2026): Die Position
  eines AnimatableBody2D **vor** `add_child()` setzen. Im Baum uebernimmt er
  eine neue Position erst im naechsten Physik-Schritt; vorher stand das
  Projektil fuer ein Bild bei (0, 0) (links oben im Level).
- **Drehbar (seit v0.63):** Ein gedrehter Werfer schiesst in seine Richtung
  (z. B. 90 Grad gedreht: von der Decke senkrecht nach unten); die Rakete
  fliegt mitgedreht. Nicht waagrecht fliegende Raketen sind **rundum
  toedlich** (Gefahrenzone 2 px groesser als der Koerper, kein Mitfahren),
  damit man nicht zwischen zwei dicht fallenden Raketen ueberlebt. Werfer
  unter einem einfachen Node (ohne Position) haengen ihre Raketen in den
  naechsten Node2D darueber.
- **Nur die Spitze toedlich (seit v0.86, Wunsch des Nutzers):** Bei
  waagrechten Raketen ist nur ein 6 x 24 px grosser Streifen an der Spitze
  (in Flugrichtung) toedlich; Heck und Oberseite sind harmlos. Senkrechte
  Raketen bleiben rundum toedlich. Test `tests/test_rocket_hitbox.gd`.
- **Einschlag-Effekt (seit v0.88, Wunsch des Nutzers):** Trifft eine Rakete
  ein Hindernis, spruehen an der Trefferstelle 14 Funken und Rauchwoelkchen
  im Halbkreis vom Hindernis weg (weiss, gelb, orange, grau; Palette 1.7),
  wie der Staub beim Springen. `DustPuff.burst()` in
  `scripts/player/dust_puff.gd`, Aufruf in `projectile.gd`
  (`IMPACT_PARTS`, `IMPACT_SPEED`). Test `tests/test_rocket_impact.gd`.
- **Gleichzeitig-Schalter (seit v0.71):** `scenes/objects/sync_gate.tscn`
  (Skript `scripts/objects/sync_gate.gd`, Kategorie Schalter im Baukasten):
  sendet `action` an `targets` erst, wenn alle `sources` (Trefferflaechen,
  Lichtschranken; brauchen das Signal `triggered`) innerhalb von
  `tolerance` Sekunden (Standard 0,3, echte Zeit) ausgeloest haben;
  `one_shot`. Kleiner Kasten mit einer Lampe je Ausloeser (gelb = wartet,
  gruen = geschafft). Trefferflaechen senden dafuer seit v0.71 `triggered`.
- **Werfer "ein Schuss pro Signal" (seit v0.71):** `fire_on_signal`:
  activate()/toggle() feuert sofort genau einen Schuss, kein eigener Takt.
- **Zeitschaltuhr mit Versatz (seit v0.71):** `start_offset` (mit
  `autostart`): beginnt, als liefe sie schon so lange (Regel 17).
- **Laser, wieder an nach Signal (seit v0.65):** `reactivate_after`
  (Sekunden, 0 = aus): Schaltet ein Signal den Laser ab, geht er nach
  dieser Zeit von selbst wieder an (Warnung inklusive); jedes weitere
  Abschalten setzt den Countdown zurueck. Level 5: Laser dauerhaft an, die
  Lichtschranke schaltet ihn fuer 3 s ab.
- **Wandhinweis "+" (seit v0.65):** Ein Eintrag "+" in `keys` erscheint als
  Pluszeichen ohne Tastenrahmen (z. B. "SHIFT", "+", "WHEEL DOWN").
- **Projektil-Werfer:** `scenes/objects/projectile_launcher.tscn` (32 x 48,
  fest, Ebene 1). Im Inspector je Werfer: `direction` (rechts/links),
  `fire_interval` (Standard 4 s), `first_shot_delay` (Standard 1 s, zum
  Versetzen mehrerer Werfer), `projectile_speed` (Standard 120 px/s, langsamer
  als der Professor), `max_distance`, `active`, `projectiles_block_laser`
  (Standard aus; an = seine Projektile halten toedliche Laser auf, 12a).
  Sein Takt laeuft in der
  Zeitblase mit. Er ist Signal-Empfaenger (Lichtschranke kann ihn schalten).
- Ladebalken (09.11.2026, Wunsch des Nutzers): Im Gehaeuse fuellt sich ein
  senkrechter gelber Balken (6 x 22 px) bis zum naechsten Schuss; ist er voll,
  feuert der Werfer. Er laeuft mit dem Takt, also auch langsamer oder
  schneller in der Zeitblase, und bleibt stehen, solange der Werfer aus ist.

**Pendel / rotierende Gefahr**

- Toedliches Objekt an einem Seil, pendelt oder rotiert zu schnell zum
  Passieren; durch Verlangsamen ueberwindbar.
- Ideen fuer Beschleunigung: Ein schneller schwingendes Pendel trifft einen
  Schalter oder zerschlaegt eine Wand; zwei gegenlaeufige Pendel
  synchronisieren, um eine Luecke zu erzeugen.
- Umgesetzt (Schritt 11, 09.11.2026): `scenes/objects/pendulum.tscn`, eine
  Szene fuer beide Varianten. Der Node ist der Aufhaengepunkt; daran haengt an
  einer Stange eine Stachelkugel (32 x 32, toedlicher Kreis mit Radius 13,
  etwas nachsichtig). Nur die Kugel ist toedlich, die Stange nicht. Im
  Inspector: `mode` (schwingen / drehen), `length` (Standard 96 px),
  `amplitude` (nur schwingen, Grad zu jeder Seite, Standard 45), `period`
  (ganze Schwingung bzw. Drehung, Standard 1,6 s), `start_phase` (zum
  Versetzen mehrerer Pendel), `clockwise` (nur drehen). Im Editor sofort an
  der Startstellung sichtbar. Die Zeitblase wirkt, sobald sie die Kugel
  beruehrt. Das Bild der Kugel dreht sich nicht mit (sonst passen Licht und
  Schatten nicht), nur die Stange schwenkt.
- Noch nicht gebaut: Pendel trifft Schalter bzw. zerschlaegt eine Wand
  (Ideen oben); Pendel als Signal-Empfaenger. Folgt, wenn ein Level es
  braucht.

**Fliegende Plattform**

- Bewegt sich horizontal oder auf beliebiger Bahn; in der Blase schneller
  oder langsamer.
- Sicher und berechenbar, gut fuer Einsteiger-Level.
- Umgesetzt (Schritt 5): Szene `scenes/objects/flying_platform.tscn`
  (64 x 16, begehbare Oberseite 10 px hoch, Kollisionsebene 1). Je Plattform
  im Inspector: Strecke `travel` (vom Startpunkt zum Wendepunkt), Fahrzeit
  `travel_time` fuer eine Richtung (Standard 1,5 s) und Startposition auf der
  Strecke. Faehrt hin und her, an den Enden weich abgebremst. Der Professor
  faehrt darauf mit.
- Weitere Einstellungen (07.11.2026): `active` (faehrt beim Start; aus = sie
  wartet auf ein Signal) und `wait_time` (Pause an jedem Ende in Sekunden,
  laeuft in der Zeitblase mit; Standard 0). Die Plattform ist
  Signal-Empfaenger (siehe unten).
- Von unten durchspringbar (09.11.2026, Wunsch des Nutzers): Einweg-Kollision,
  man stoesst nicht mit dem Kopf an und landet oben drauf.
- Anzeige im Editor (Wunsch des Nutzers, 13.11.2026): Die Plattform zeigt
  im Editor ihre Strecke: gelbe gestrichelte Linie von der Startposition zum
  Wendepunkt (`travel`), dort ein blauer Umriss der Plattform, und eine
  gruene Raute, wo sie beim Levelstart steht (`start_offset`; bei 0 unter
  der Plattform). Aendert sich `travel` oder `start_offset`, passt sich die
  Anzeige sofort an. Im Spiel unsichtbar.

**Lichtschranke (neu, 07.11.2026, Wunsch des Nutzers)**

- Laserstrahl zwischen zwei Sendern. Laeuft der Professor hindurch, sendet
  sie ein Signal an ihre Ziele, z. B. faehrt eine Plattform los oder bleibt
  stehen. Darueberspringen geht nur, wenn der Strahl niedrig genug ist.
- Szene `scenes/objects/light_barrier.tscn`. Der Node ist Sender A, Sender B
  liegt bei `beam_end` (relativ, Standard 9 Tiles nach oben). Im Inspector:
  `targets` (Liste der Ziele), `action` (umschalten / einschalten /
  ausschalten), `one_shot` (nur einmal, danach erlischt der Strahl). Strahl
  und Sender sind schon im Editor sichtbar.
- Loest einmal pro Durchqueren aus; wer im Strahl stehen bleibt, loest nicht
  erneut aus. Beim Ausloesen blitzt der Strahl kurz weiss.
- Aussehen (seit Schritt 12a blau, damit Rot dem toedlichen Laser
  vorbehalten ist): Strahl 3 px (`4d9be6`, Kern `8fd3ff`), verbraucht
  `484a77`, Blitz weiss. Linse des Senders ebenfalls blau.
- Auch Projektile loesen sie aus (festgelegt am 09.11.2026). Ausgeloest wird
  nur, wenn der Strahl vorher frei war: Wer auf einem Projektil mitfliegt,
  durchquert den Strahl zusammen mit ihm, das zaehlt als ein Durchqueren.
- Offen: Ob die Zeitblase auf die Lichtschranke wirkt (bisher nicht).

**Toedlicher Laser (festgelegt am 10.11.2026, umgesetzt in Schritt 12a)**

- Laserstrahl zwischen zwei Sendern wie bei der Lichtschranke, aber
  toedlich: Beruehrt der Professor den Strahl, stirbt er. Er sendet kein
  Signal.
- Aufbau wie `light_barrier`: Node = Sender A, Sender B bei `beam_end`
  (relativ), im Editor sichtbar.
- Tod ueber den Baustein `Hazard` (Ebene 2 "player"); der Schalter
  "Unverwundbar" im F1-Menue gilt.
- **Takt (festgelegt):** Der Laser geht im Takt an und aus. Im Inspector:
  Dauer an, Dauer aus und Startversatz (zum Versetzen mehrerer Laser);
  optional dauerhaft an. Der Takt laeuft in der Zeitblase langsamer oder
  schneller mit.
- **Aussehen:** Rot, damit er sich klar von der (dann blauen) Lichtschranke
  unterscheidet; dickerer Strahl und leichtes Flackern. Kurz vor dem
  Einschalten erscheint als Warnung ein duenner, blasser Strahl
  (festgelegt). Alle Farben aus Resurrect 64.
- **Signal-Empfaenger (festgelegt am 12.11.2026):** `activate()` schaltet
  ein (der Takt beginnt mit dem Warnstrahl), `deactivate()` schaltet ganz
  aus (Takt steht), `toggle()` schaltet um.
- **Projektile (festgelegt am 12.11.2026):** Optional halten Projektile den
  Strahl auf; hinter dem Projektil ist er unterbrochen. Einstellbar am
  Werfer (`projectiles_block_laser`, Standard aus), weil die Projektile vom
  Werfer erzeugt werden.
- **Umsetzung (Schritt 12a, 12.11.2026):** Szene
  `scenes/objects/deadly_laser.tscn`, Skript `scripts/objects/deadly_laser.gd`
  (abgeleitet von `Hazard`). Im Inspector: `beam_end` (Standard 9 Tiles nach
  oben), Gruppe Takt: `on_time` und `off_time` (je 1,5 s, die Warnung zaehlt
  zur Aus-Zeit), `start_offset` (Versatz im Takt beim Levelstart, 0 =
  beginnt mit "an"), `warning_time` (0,4 s), `always_on`; Gruppe Steuerung:
  `active` (laeuft beim Start). Zustaende aus, Warnung, an; toedlich nur
  "an" (steht der Professor beim Einschalten im Strahl, stirbt er). Der Takt
  laeuft mit der Zeitblase, sobald sie irgendeinen Teil des Strahls
  beruehrt. Signal `switched(is_on)` beim An- und Ausgehen.
- **Aussehen (umgesetzt):** an = 5 px `ae2334` aussen, 3 px `e83b3b`, Kern
  1 px `f68181`, der flackernd weiss aufblitzt (aussen dann 4 px); Warnung =
  1 px `f68181` gestrichelt; aus = nur die Sender. Im Editor wird der
  Strahl immer "an" gezeigt.
- In der Sandbox steht ein Laser bei x = 304 (vor Block 1) im Standardtakt.

**Signal-Empfaenger (Schnittstelle, 07.11.2026)**

- Alles, was von Ausloesern (Lichtschranke, Trefferflaeche) gesteuert
  wird, hat die Funktionen `activate()`, `deactivate()` und `toggle()`.
  Bisher: fliegende Plattform, Projektil-Werfer, Tuer, Zeitschaltuhr (die
  selbst auch Ausloeser ist), toedlicher Laser. Spaetere Empfaenger
  bauen dieselben drei Funktionen ein; der Ausloeser muss dafuer nicht
  geaendert werden. Das Senden an die Ziele uebernimmt bei allen Ausloesern
  `scripts/objects/signal_sender.gd`.
- Idee: aus der Ferne mit gestreckter Blase abbremsen, um sie zu erreichen,
  dann beschleunigen (z. B. um vor einer sich schliessenden Tuer anzukommen).

**Timer / Zeitschaltuhr / Zeitbombe**

- Laeuft in der Blase langsamer oder schneller; zwei asynchrone Timer
  lassen sich synchronisieren.
- Gut zum Erlernen der Mechanik ohne Gefahr.
- Ideen: Tuer mit Zeitschaltuhr laenger offen halten; Bombe bremsen, um zu
  entkommen, oder beschleunigen, um eine Wand zu sprengen.
- Umgesetzt (Schritt 12, 09.11.2026): Zeitschaltuhr
  `scenes/objects/time_switch.tscn` (32 x 32, Node in der Mitte, keine
  Kollision). Sie sitzt zwischen Ausloeser und Zielen: Ein Signal startet den
  Countdown und sendet sofort `start_action` (Standard einschalten, z. B. Tuer
  auf); nach Ablauf sendet sie `end_action` (Standard ausschalten, Tuer zu).
  Im Inspector: `duration` (Standard 3 s), `targets`, `start_action`,
  `end_action`, `restart_on_trigger` (neues Signal startet die Zeit von vorn,
  Standard an), `autostart`, `repeat` (Taktgeber, startet nach Ablauf neu).
- Signal-Empfaenger: `activate()` = starten bzw. neu starten,
  `deactivate()` = sofort beenden, `toggle()` = starten bzw. beenden. Ein
  Neustart waehrend des Laufens sendet kein zweites Startsignal (wichtig bei
  "umschalten").
- Ziffernblatt: Die Restzeit schrumpft als gelbes Tortenstueck im
  Uhrzeigersinn, im letzten Viertel rot; der Zeiger steht an der Kante.
  In der Zeitblase laeuft sie langsamer oder schneller.
- Noch nicht gebaut: Zeitbombe (Idee oben).

**Toedliche Objekte: Baustein Hazard (07.11.2026)**

- Alles Toedliche nutzt den Baustein `Hazard` (Area2D, erkennt Ebene 2
  "player"): Beruehrt der Professor die Flaeche, ruft er dessen `die()` auf.
  Geprueft wird jeden Physik-Schritt; abgeleitete Skripte koennen ueber
  `_is_safe_for()` Ausnahmen festlegen (z. B. Schonzeit beim Projektil).
  Spaetere Gefahren (Projektil, Pendel) bauen darauf auf. Fuer eine
  unsichtbare Todeszone (z. B. Abgrund) genuegt eine Area2D mit
  `hazard.gd` und einer Form.

**Starkstrom-Bodenplatte (07.11.2026, Testobjekt fuer Schritt 7)**

- Reihe knisternder Platten mit Warnstreifen; toedlich bei Beruehrung.
  Wird anstelle von Boden-Tiles in eine Luecke gesetzt (Node an der linken
  oberen Ecke der ersten Platte, Breite `width_tiles`, im Editor sichtbar).
- Szene `scenes/objects/electric_floor.tscn`.
- Offen: ob die Zeitblase auf sie wirkt (z. B. Funken verlangsamen).

**Schalter / Trefferflaechen**

- Werden von Projektilen ausgeloest (elektrischer Impuls) und oeffnen z. B.
  Tueren.
- Umgesetzt (Schritt 10, 08.11.2026): `scenes/objects/impact_switch.tscn`
  (16 x 48, fest, Ebene 1, Node in der Mitte). Im Inspector: `targets` und
  `action` (umschalten / einschalten / ausschalten) wie bei der
  Lichtschranke. Nur Projektile loesen aus, der Professor nicht; er kann aber
  darauf stehen. Beim Treffer verschwindet das Projektil und es spruehen kurz
  Funken. Beliebig viele Treffer, je Treffer ein Signal.
- Technik: Das Projektil ruft beim Aufprall `on_projectile_hit()` am
  getroffenen Objekt auf, falls es die Funktion hat. Spaetere Objekte, die auf
  Treffer reagieren, bauen dieselbe Funktion ein.
- Offen: Synchron-Raetsel (zwei Treffer innerhalb von ca. 0,5 s, siehe
  Projektil). Noch nicht gebaut, Umsetzung folgt, wenn das erste Level es
  braucht.

**Tuer (Schritt 10, 08.11.2026)**

- `scenes/objects/door.tscn` (16 x 80, Ebene 1, Node in der Mitte der
  geschlossenen Tuer). Im Inspector: `travel` (Weg von zu nach auf, Standard
  80 px nach oben), `move_time` (Standard 0,4 s), `start_open`.
- **Gedrehte Tuer (seit v0.89, Wunsch des Nutzers):** `travel` dreht sich
  mit der Tuer. Um 90 Grad gedreht (`rotation` = 90) liegt sie waagrecht und
  gleitet mit dem Standardwert nach rechts auf, bei -90 nach links. In
  Level 9 so eingesetzt (verschwindet rechts in der Wand).
- Signal-Empfaenger: `activate()` = oeffnen, `deactivate()` = schliessen,
  `toggle()` = umschalten. Oeffnen und Schliessen laufen in der Zeitblase
  langsamer oder schneller.
- Haelt den Professor und Projektile auf. Steht beim Schliessen jemand im Weg
  (Ebene 2 oder 3), wartet sie und schliesst danach weiter; es gibt also kein
  Einklemmen und keinen Tod durch die Tuer.
- Liegt hinter den Tiles (`z_index` -1). Beim Levelbau einen Sturz aus Tiles
  ueber die Tuer setzen, der mindestens so hoch ist wie der Weg `travel` und
  unten weniger als die Sprunghoehe (ca. 100 px) Luecke laesst: Dann
  verschwindet die offene Tuer darin und man kann sie nicht ueberspringen.

**Magnet**

- Elektromagnet, der rhythmisch an- und ausgeht und per Zeitblase gesteuert
  wird.
- **Umgesetzt (Schritt 21, 13.11.2026):** `scenes/objects/magnet.tscn`
  (Skript `scripts/objects/magnet.gd`, fester Koerper auf Ebene 1, Ursprung
  oben Mitte, an die Decke setzen). Solange das Feld an ist, zieht er den
  Professor nach oben, wenn dieser unter ihm im Feld steht (Metallteile im
  Exoskelett); dicht darunter schwebt er und kann seitlich weg, z. B. auf
  einen hohen Vorsprung. Feldlinien laufen nach oben, kurz vor dem
  Ausschalten flackert das Feld (Warnung). Im Inspector: Takt `on_time` 3 s,
  `off_time` 2 s, `start_offset`, `warning_time` 0,6 s, `always_on`,
  `active`; Feld `reach` 460 px, `field_width` 48 px, `lift_speed`
  240 px/s, `lift_accel`, `hover_gap`. Signal-Empfaenger; der Takt laeuft
  mit der Zeitblase, wenn sie den Magneten beruehrt. Im Editor zeigt ein
  gestrichelter Rahmen das Feld. Der Professor hat dafuer
  `apply_magnet_force()`.
- **Erweitert (14.11.2026, Wunsch des Nutzers):** `mode` Anziehen (zur
  Polplatte hin, dicht davor schweben) oder Abstossen (weg); die Feldlinien
  fliessen entsprechend zum Magneten hin bzw. von ihm weg. Das Feld zeigt
  immer von der Polplatte weg und dreht sich mit dem Magneten (Rotation):
  an der Decke nach unten, an einer Wand zur Seite, auf dem Boden nach oben.
  Seit v0.66: `mode` steht ganz oben im Inspector (Attract = anziehen,
  Repel = wegdruecken); `lift_speed` und `lift_accel` nur noch positiv
  (vorher liess sich die Richtung auch ueber negative Werte drehen).
  Test `tests/test_magnet.gd`.
  `field_width` verbreitert Magnet (Enden bleiben, die Spule wird
  gestreckt), Kollision und Feld. Im Editor zeigen Pfeile die Richtung.
  Der Professor hat `apply_magnet_force(richtung, tempo, beschleunigung)`:
  Die Geschwindigkeit in Feldrichtung geht auf das Tempo; zeigt die Kraft
  nach oben, wirkt keine Schwerkraft; zieht sie seitlich, bremst der Boden
  ohne Eingabe nicht dagegen.

**Umfang:** Die Elemente reichen fuer einen Jam. Lieber kombinieren als
neue erfinden.

**Ideenpool Beschleunigung (nur Inspiration, nicht festgelegt):**

- Ranke, die beschleunigt zur Kletterhilfe oder Bruecke waechst.
- Wasserhahn bzw. Tropfstein fuellt ein Becken, schwimmende Plattform steigt.
- Rostige Gitter bzw. Holzbarrieren altern im Zeitraffer und zerfallen.
- Kerze bzw. Zuendschnur brennt schneller ab und loest etwas aus.
- Eisblock schmilzt beschleunigt; Wasser gefriert bei Verlangsamung (nutzt
  beide Richtungen).

Offene Punkte:

- Bisher dominiert das Verlangsamen. Es fehlen Elemente, bei denen
  Beschleunigen der Hauptzweck ist; ob und welche aus dem Ideenpool
  aufgenommen werden.

### 2.5 Menues und Einstieg ins Spiel

- **Titelbildschirm:** drei Knoepfe: New Game, Continue und Beenden.
  - Continue ist nur aktiv, wenn ein Spielstand existiert, sonst
    ausgegraut.
  - New Game ueberschreibt einen vorhandenen Spielstand; vorher erscheint
    eine Sicherheitsabfrage.
  - Hinweis: Im Browser kann sich ein Spiel nicht selbst beenden (siehe
    6.2); dort wird Beenden ausgeblendet.
  - **Umgesetzt (Schritt 16, 12.11.2026):** `scenes/ui/title_screen.tscn`
    (Skript `scripts/ui/title_screen.gd`) ist die Hauptszene. Schriftzug
    "TIME SHIFTER", Knoepfe New Game, Continue, Quit; bedienbar mit Maus
    und Tastatur (Pfeiltasten, Enter; Fokus startet auf Continue, ohne
    Spielstand auf New Game). Sicherheitsabfrage als Kasten mit Yes/No
    (Fokus auf No, Esc = No). Texte in `dialogues/menu.json`. Platzhalter-
    Look in Palettenfarben, echte Gestaltung mit Schritt 19.
  - New Game zeigt seit Schritt 22 zuerst das Intro (3.5).
  - Eingabesperre (13.11.2026): Die Knoepfe reagieren erst 0,3 s nach dem
    Erscheinen, damit eine noch gedrueckte Taste vom Endbildschirm nicht
    sofort New Game ausloest.
  - **Gestaltung (seit v0.84, Review):** Das Comic-Bild "Schweissen"
    (`graphics/intro/intro_s2.png`, 2-fach, 900 x 360) steht als Buehne
    oben in einem schmalen Rahmen (`625565`), der Schriftzug "TIME
    SHIFTER" (Schrift 64, gelb mit dunklem Umriss) liegt oben darauf.
    Darunter stehen die drei Knoepfe nebeneinander (je 200 px breit);
    Pfeiltasten links/rechts und hoch/runter wechseln zwischen ihnen.
- **Intro-Sequenz** nach New Game: Comic zum Durchklicken (siehe 3.5),
  danach startet das Spiel direkt in der Werkstatt (umgesetzt in Schritt 22;
  Esc ueberspringt).
- **Hauptmenue / Levelauswahl:** [offen]
- **Spielmenue (Pause, seit v0.61):** Esc im Level oeffnet ein Menue, das
  Spiel pausiert. Continue oder Esc schliesst es. Settings: Lautstaerke
  (Volume = gesamt, Effects, Ambience, Music; Schieberegler in 5-%-Schritten,
  Voreinstellung gesamt 50 %, Rest 100 %), gespeichert in
  `user://settings.cfg` (nicht im Spielstand). Quit fragt nach (Fortschritt
  seit der letzten Klonstation geht verloren), Ja = zurueck zum
  Titelbildschirm. Oeffnet nicht im Titel, Intro, Ende, waehrend eines
  Levelwechsels oder bei offenem Bedienfeld/Entwicklermenue; Shift oeffnet
  bei offenem Menue kein Bedienfeld. Umsetzung: Autoload `PauseMenu`
  (`scripts/autoload/pause_menu.gd`), Look aus `scripts/ui/menu_style.gd`
  (auch Titel), Texte in `dialogues/menu.json`.
- **Einstellungen:** nur im Spielmenue (Lautstaerke).
- **Credits / Abspann:** waehrend der Fahrstuhlfahrt nach dem letzten Level
  (siehe 3.5; umgesetzt in Schritt 23).

### 2.6 Scheitern und Wiederaufnahme

Festgelegt: Am Anfang jedes Levels steht ein Checkpoint. Stirbt der
Professor, startet er wieder am Anfang des aktuellen Levels; der
Fortschritt bleibt erhalten.

- Story-Begruendung: Der Checkpoint ist eine **Klonstation**. Der Professor
  hat seine DNA entschluesselt und kann sich selbst aus Materie nachbilden,
  inklusive Gehirn und Gedanken. Bei jedem Tod stirbt er tatsaechlich, wird
  aber neu gebaut und macht weiter.
- Humor-Idee: beim Respawn ein trockener Kommentar wie "Nummer 47, auf ein
  Neues."
- Verworfen: Zeitanker-Station als Alternative.

**Umsetzung (Schritt 7, 07.11.2026):**

- Klonstation: `scenes/objects/clone_station.tscn` (Kapsel 48 x 80, der
  Node liegt am Boden in der Mitte; dort erscheint der Professor). Sie
  ersetzt den bisherigen Startpunkt; jedes Level braucht genau eine.
- Erscheinen: flackernder Klon-Strahl in der Kapsel, der Professor flackert
  auf; 0,5 s lang ist die Steuerung gesperrt (`spawn_time`). Die Kamera
  springt sofort auf ihn.
- Tod: Der Professor bleibt stehen, flackert 0,5 s und verschwindet. Nach
  0,7 s (`restart_delay`) wird das Level neu geladen. Dabei wird alles im
  Level zurueckgesetzt (Plattformen, Lichtschranken, Zeitstufe = normal;
  festgelegt am 07.11.2026: Zeitstufe startet nach dem Tod wieder auf
  normal).
- Wer toedlich ist, entscheidet der Baustein `Hazard`
  (`scripts/objects/hazard.gd`, siehe 2.4).
- Spaeter: Klon-Nummer und Respawn-Spruch (Schritt 18).

### 2.7 Spielstand und Fortschritt

- **Was wird gespeichert:** der Spielfortschritt: erreichtes Level
  (Kennung = Dateiname), freigeschaltete Upgrades (Kennungen) und
  Fortschrittsmarken. Nicht gespeichert: Zustand innerhalb eines Levels
  (Neustart am Levelanfang).
- **Wo der Spieler nach dem Laden startet:** am Anfang des zuletzt
  erreichten Levels (Klonstation).
- **Anzahl Spielstaende:** einer (New Game ueberschreibt ihn).
- **Wann gespeichert wird:** automatisch zu Beginn jedes Levels aus der
  Levelreihenfolge (auch beim Neustart nach dem Tod; so bleiben Upgrades aus
  dem Level erhalten). Die Sandbox speichert nicht. Im Browser genauso:
  Godot legt `user://` dort dauerhaft im Browser-Speicher (IndexedDB) ab.
- **Technik (umgesetzt in Schritt 16):** globales System `SaveGame`
  (`scripts/autoload/save_game.gd`), die einzige Stelle, die speichert und
  laedt. JSON-Datei `user://savegame.json` mit `version` (derzeit 1),
  `level`, `upgrades`, `flags`. Geschrieben wird erst in eine Zwischendatei,
  dann umbenannt (bricht das Schreiben ab, bleibt der alte Stand heil).
  Fehlt die Datei, gibt es keinen Spielstand; ist sie beschaedigt oder
  stammt aus einer neueren Version, wird sie als `.bak` beiseite gelegt.
  Aeltere Versionen wandelt `_upgrade_data()` um, sobald sich das Format
  aendert. Continue laedt den Stand und startet am Anfang des gespeicherten
  Levels (unbekannte Kennung = erstes Level). New Game setzt alles zurueck;
  der alte Stand wird beim ersten Level ueberschrieben.
- **Testmodus:** Nach dem Laden eines Test-Szenarios (F1) wird in
  `user://savegame_test.json` gespeichert; der echte Spielstand bleibt
  unberuehrt. New Game oder Continue beenden den Testmodus.
- **Fortschrittsmarken (Story Flags):** benannte Ja-Nein-Marken fuer jede
  Teilhandlung; Benennung siehe 1.6.
- **Klone je Level (seit v0.84):** `level_clone` im Spielstand = Klon-Nummer
  beim ersten Betreten des aktuellen Levels (bleibt beim Neustart nach dem
  Tod). `SaveGame.clones_this_level()` liefert die Tode im Level fuer die
  Etagenanzeige (2.9). Fehlt der Wert (alter Spielstand), gilt die
  aktuelle Klon-Nummer; das Format bleibt Version 1.

### 2.8 Texte und Dialoge

- Festgelegt: Der Professor droppt immer wieder zufaellige lustige Sprueche,
  dargestellt als **Sprechblase ueber dem Professor**. Inhalt und Beispiele
  siehe 3.6.
- Respawn-Kommentar an der Klonstation (siehe 2.6).
- Intro und Abspann siehe 3.5. Das Intro kommt ohne Text aus (nur Bilder
  und vereinzelte Emoji-Sprechblasen).
- Fahrstuhl in der Werkstatt: Mit E erscheint eine Sprechblase des
  Professors (Keycard geroestet, Fahrstuhl nicht nutzbar). Text englisch in
  `dialogues/speech.json` (Kennung `speech_elevator_keycard`). Vorschlag der
  KI (12.11.2026, aenderbar): "My keycard is toast. Literally. Guess I'm
  taking the scenic route... through my own traps." (Entwurf: "Meine
  Keycard ist Toast. Woertlich. Dann nehme ich wohl die Panoramaroute ...
  durch meine eigenen Fallen.")
- **Sprechblase, einfache Fassung (Schritt 16a):** `scripts/ui/speech_bubble.gd`
  (`SpeechBubble.say(figur, text_id)`): weisser Kasten mit dunklem Rand und
  Spitze nach unten ueber dem Kopf, folgt der Figur, bricht nach 220 px um,
  steht 2 s plus 0,05 s pro Zeichen, das Spiel laeuft weiter. Eine neue
  Blase ersetzt die alte. Das richtige System folgt mit Schritt 18.
- Spieltexte liest `scripts/ui/game_texts.gd` (`GameTexts.get_text(datei,
  kennung)`) aus `dialogues/<datei>.json`; fehlt eine Kennung, erscheint die
  Kennung selbst.
- **Sprechblasen-System (umgesetzt in Schritt 18, 13.11.2026):** Baustein
  `Quips` im Professor (`scripts/player/professor_quips.gd`):
  - Zufaellige Sprueche in zufaelligen Abstaenden (35 bis 70 s, erster nach
    20 s), nie zweimal hintereinander derselbe, nur wenn gerade keine Blase
    steht. Das Spiel laeuft dabei weiter.
  - Respawn-Spruch nach jedem Tod beim Erscheinen in der Klonstation, mit
    Klon-Nummer (Platzhalter `{n}`, z. B. "Clone #47. Let's try that
    again."). Die Klon-Nummer beginnt bei 1, jeder Tod zaehlt hoch; sie
    steht im Spielstand (`clone`).
  - Texte in `dialogues/speech.json`: Liste `quips_random` (12 Sprueche,
    frei uebersetzt aus 3.6 plus neue im selben Ton), Liste `quips_respawn`
    (5 Varianten). Weitere Sprueche einfach in die Listen schreiben.
  - Einstellungen in `data/speech_settings.tres` (Klasse `SpeechSettings`):
    Abstaende, erste Wartezeit, an/aus, Wahrscheinlichkeit und Wartezeit des
    Respawn-Spruchs, Lesezeit der Blase (Grundzeit + Zeit pro Zeichen).
  - `SpeechBubble.say(figur, text_id)` bzw. `say_text(figur, text)`;
    `GameTexts.get_list()` liest Listen.
  - **Stoeren das Springen nicht (seit v0.77, Wunsch des Nutzers):**
    Zufaellige und Respawn-Sprueche kommen nur, wenn der Professor still
    auf dem Boden steht (`idle_required` 1,5 s; Respawn wartet hoechstens
    `respawn_max_wait` 6 s, sonst entfaellt er), und verschwinden, sobald
    er laeuft oder springt (`say_text(..., dismiss_on_move = true)`).
    Wichtige Hinweise wie der Fahrstuhl bleiben stehen. Die Blase ist
    kleiner (Schrift 10, hoechstens 140 px breit, Rand 3 px) und bleibt am
    Bildrand im Bild (die Spitze zeigt weiter auf die Figur).
    Test `tests/test_speech.gd`.
  - **Durchscheinende Flaeche (seit v0.87, Wunsch des Nutzers, Ausnahme in
    1.7):** Die weisse Flaeche hat die Deckkraft `bubble_fill_alpha`
    (0,75, im Inspector einstellbar); Rand, Spitze und Text bleiben
    deckend. Dafuer zeichnet `speech_bubble.gd` Flaeche, Rand und Spitze
    selbst (`_draw`), jedes Pixel genau einmal, damit die Flaeche nicht
    ueber dem Rand liegt; der PanelContainer gibt nur noch dem Text Platz.
  - **Sprueche kommen haeufiger an (seit v0.84, Review):** Erster
    Zufallsspruch nach 6 s (vorher 20 s), danach alle 25 bis 50 s (vorher
    35 bis 70 s), Stillstehen reicht 1 s (`idle_required`, vorher 1,5 s).
    Der Respawn-Spruch wartet nicht mehr auf Stillstand: Er erscheint
    0,15 s nach dem Erscheinen (`respawn_delay`, noch waehrend der
    Erscheinen-Sperre) und bleibt mindestens `respawn_min_time` 1,6 s
    stehen, auch wenn der Professor sofort losrennt; danach verschwindet er
    beim Laufen wie die anderen (`SpeechBubble.dismiss_grace`).
    `respawn_max_wait` ist entfallen. Test `tests/test_polish.gd`.

### 2.9 Leveldesign

- **Struktur (geaendert am 13.11.2026, Wunsch des Nutzers):** Keine
  Bereiche mehr. Die Level sind linear durchnummeriert: `level_01`,
  `level_02`, `level_03` ... bis zum letzten Level; es geht Etage fuer Etage
  nach oben. `level_01` ist die Werkstatt mit dem Tutorial. Aufbau,
  Themen und Mechaniken der Level legt der Nutzer selbst fest.
- **Sandbox:** ein grosses Testlevel zum Ausprobieren und Debuggen
  (`scenes/test/sandbox.tscn`), nicht Teil der Levelfolge. Seit 14.11.2026
  mit zweitem Raum rechts (durch eine Oeffnung in der alten rechten Wand,
  Kamera bis x = 2240): Decken-Magnet (Anziehen) mit hohem Steg,
  Boden-Magnet als Trampolin (Abstossen), Wand-Magnet, Boden-, Wand- und
  Block-Baustein, Stege, begehbare Rohrleitung (vorn) und Rohrnetz (hinten)
  mit Dampf, Fahrstuhl mit E-Hinweis, Ausgang, Deko. Damit steht jeder
  Baustein des Baukastens mindestens einmal in der Sandbox (ein Test prueft
  das). Was der Nutzer selbst in der Sandbox gemalt hat, bleibt erhalten.
- **Umfang:** ca. 8 bis 12 Level realistisch.
- **Masse (festgelegt am 07.11.2026, passend zur Figur):** Durchgaenge
  mindestens 4 Tiles (64 px) hoch, damit der Professor (50 px) durchpasst;
  ein 3 Tiles hohes Hindernis ist nur per Sprung zu ueberwinden; Kanten bis
  5 Tiles Hoehe sind erreichbar (2.2). Der Bildschirm zeigt 60 x 33,75 Tiles
  (960 x 540), die Figur ist davon gut 3,5 Tiles hoch. Level sind
  mindestens 34 Tiles (544 px) hoch, damit die Kamera nicht ueber den Rand
  schaut.
- **Wer baut die Level:** Level-Builder in Godot: Alle Spielelemente
  (Plattformen, Projektile, Pendel, Timer, Schalter usw.) sind fertige
  Bausteine, die sich per Drag-and-drop ins Level ziehen lassen.
  **Festgelegt am 10.11.2026:** Die Level baut der Nutzer selbst; die KI
  liefert die Bausteine.

**Level-Builder (umgesetzt in Schritt 15, 12.11.2026)**

**Baukasten-Leiste im Editor (Wunsch des Nutzers, 13.11.2026):** Plugin
`addons/building_blocks/` (wie im Projekt "Just another Jump n Run"). Im
Editor rechts erscheint der Reiter "Baukasten" neben dem Inspector:

- **Bausteine** nach Gruppen (Level, Plattformen & Tueren, Gefahren,
  Ausloeser & Schalter) mit Vorschaubild. Ins Level ziehen (landet an der
  Mausposition) oder doppelklicken (landet in der Bildmitte, auf 8 px
  eingerastet, vor dem Professor, wird ausgewaehlt; Strg+Z macht es
  rueckgaengig). Der Tooltip erklaert die wichtigsten Einstellungen.
- **Neues Level anlegen ...:** fragt nach dem Dateinamen (Vorschlag: naechste
  freie Nummer `level_NN`; nur Kleinbuchstaben, Ziffern und `_`),
  legt eine geerbte Szene der Vorlage an, traegt sie hinten in
  `data/level_order.tres` ein (abschaltbar) und oeffnet sie.
- **Testlauf starten:** speichert die offene Szene und startet sie direkt im
  Testmodus (der echte Spielstand bleibt unberuehrt), mit Haken "alle
  Upgrades" auch mit Drehregler und Cursor. Technik: Die Leiste schreibt
  `user://dev_quickstart.json`, das Entwickler-Menue liest und loescht die
  Datei beim Start.
- Die Liste steht in `data/building_blocks.json` (Name, Gruppe, Szene,
  Vorschaubild mit optionalem Ausschnitt `icon_region`, Beschreibung). Neue
  Bausteine traegt die KI dort ein. Vorschaubilder sind die Platzhalter-
  Grafiken der Objekte; der Wandhinweis hat ein eigenes
  (`addons/building_blocks/icons/wall_hint.png`).
- **Malen** (seit 13.11.2026): drei Knoepfe "Boden & Waende malen",
  "Rohre vorn malen", "Rohre hinten malen". Sie waehlen im offenen Level
  die Ebene `Ground`, `PipesFront` bzw. `PipesBack` aus; unten oeffnet sich
  der TileMap-Editor. Rohre verbinden sich seit 14.11.2026 automatisch, egal
  mit welchem Rohr-Tile und in welchem Modus gemalt wird (Skript
  `scripts/levels/pipe_layer.gd` auf `PipesFront`/`PipesBack`: jede Zelle
  bekommt aus ihren Nachbarn die passende Form, die Ebene legt die Variante
  fest; auch beim Loeschen passen sich die Nachbarn an).
- Gruppen seit 13.11.2026 zusaetzlich "Waende & Boeden" (Boden, Wand, Block,
  Steg) und "Rohre & Dampf" (Dampfaustritt). Doppelklick rastet jetzt auf
  16 px (ein Tile) ein.
- Das Plugin ist in den Projekteinstellungen aktiviert; falls die Leiste
  fehlt: Projekt > Projekteinstellungen > Plugins > "Baukasten" an.

So entsteht ein neues Level (von Hand; mit dem Baukasten erledigen
"Neues Level anlegen" die Schritte 1 und 5):

1. Im Godot-Editor: Szene > Neue geerbte Szene, `scenes/levels/level_base.tscn`
   waehlen, als `scenes/levels/<name>.tscn` speichern (englisch,
   `snake_case`; der Dateiname ist die Kennung des Levels und wird danach
   nicht mehr geaendert).
2. Den Node `Ground` waehlen und mit dem Tileset malen (die Vorlage bringt
   einen Raum von 60 x 34 Tiles mit Boden, Decke und Waenden mit, der
   beliebig umgemalt und vergroessert werden darf). Die Kameragrenzen
   folgen automatisch der bemalten Flaeche (Skript `scripts/levels/level.gd`,
   Schalter `auto_camera_limits`).
3. `CloneStation` (Start) und `LevelExit` (Ziel) an ihre Plaetze ziehen.
4. Bausteine aus `scenes/objects/` per Drag-and-drop aus dem Dateisystem
   ins Level ziehen und im Inspector einstellen (Tabelle unten). Signale:
   beim Ausloeser die Ziele in `targets` eintragen.
5. Das Level in `data/level_order.tres` an der gewuenschten Stelle der
   Liste `levels` eintragen.

Die Vorlage enthaelt: Hintergrund (`Background`), `Ground`, `CloneStation`,
`LevelExit`, `Professor`, `Camera` (folgt dem Professor), Zeitsymbol
(`TimeStageIndicator`) und Bedienfeld (`TimeShifterPanel`). Aendert sich die
Vorlage (z. B. neues UI-Element), haben es sofort alle Level. Geerbte Nodes
lassen sich im Level verschieben und einstellen, aber nicht loeschen. Seit v0.72
ist das Bedienfeld in der Vorlage ausgeblendet (`visible = false`), damit es
im Editor nicht die Sicht versperrt; im Spiel oeffnet Shift es wie bisher.
**Kamera mit Spielraum (seit v0.79, Idee des Nutzers):** Das ganze Level
ist immer zu 100 % sichtbar, die Kamera folgt trotzdem dem Professor und
stellt ihn staerker in die Mitte. Dafuer zoomt sie leicht heraus (etwa
0,88), sodass um das Level ein Rand von `camera_follow_room` (seit v0.80 120 px
waagrecht, senkrecht im Bildverhaeltnis; Inspector der Level-Wurzel) frei
bleibt; die Grenzen liegen so, dass an jeder Kameraposition das ganze Level
im Bild ist. Den Rand fuellt `Level` beim Start mit massiver Wand (Tile
der linken oberen Ecke). Die hinteren Ebenen laufen dabei langsamer
(urspruenglicher Parallax nach der Kamera). Die Warnstreifen der Rueckwand
unter den Aussenwaenden ersetzt `Level` beim Start durch das normale
Muster, sonst schoebe der Parallax sie ins Bild. Die Werkstatt hat
`camera_follow_room = 0` und behaelt Zoom 2. Verworfen: Zoom 1,5 (v0.74),
Parallax nach der Figur (v0.75), Zoom 1,15 (v0.78). Test
`tests/test_parallax.gd`. Ruckeln behoben (v0.80): Stand die Kamera an
ihrer Grenze, schwankte ihre Mitte winzig um einen halben Pixel und die
Ebenen sprangen beim Runden jedes Bild um 1 px; `ParallaxDriver` glaettet
die Kameramitte jetzt vor dem Runden auf 1/20 Pixel.

**Bausteine** (alle in `scenes/objects/`, Node-Ursprung jeweils wie
angegeben; Details in 2.4):

| Baustein | Szene | Ursprung | Wichtige Einstellungen |
| --- | --- | --- | --- |
| Klonstation | `clone_station` | Boden, Mitte | `spawn_time`, `restart_delay` |
| Ausgang | `level_exit` | Boden, Mitte | `target_level` (leer = Reihenfolge) |
| Fliegende Plattform | `flying_platform` | Mitte | `travel`, `travel_time`, `start_offset`, `wait_time`, `active` |
| Lichtschranke | `light_barrier` | Sender A | `beam_end`, `targets`, `action`, `one_shot` |
| Toedlicher Laser | `deadly_laser` | Sender A | `beam_end`, Takt, `start_offset`, `always_on`, `active` |
| Starkstrom-Boden | `electric_floor` | links oben | `width_tiles` |
| Projektil-Werfer | `projectile_launcher` | Mitte | Richtung, Takt, Tempo, `projectiles_block_laser` |
| Trefferflaeche | `impact_switch` | Mitte | `targets`, `action` |
| Tuer | `door` | Mitte | `travel`, `move_time`, `start_open` (Signal-Empfaenger) |
| Zeitschaltuhr | `time_switch` | Mitte | `duration`, `targets`, Aktionen, `repeat` |
| Pendel / Stachelkugel | `pendulum` | Aufhaengung bzw. Achse | `mode`, `length`, `amplitude`, `period`, `start_phase`, `clockwise` |
| Schrotthaufen | `scrap_heap` | Boden, Mitte | `upgrade` |
| Fahrstuhl | `elevator` | Boden, Mitte der Tuer | `text_id`, `prompt_offset` |
| Wandhinweis | `wall_hint` | Mitte oben | `keys`, `text_id`, `paint` |
| Boden / Wand / Block / Steg | `floor_block`, `wall_block`, `solid_block`, `ledge` (alle `terrain_block`) | links oben | `size_tiles`, `style` (Boden oder Block), `one_way` |
| Dampfaustritt | `steam_vent` | Austrittsstelle | `direction`, `interval`, `puff_time`, `start_offset`, `reach` |

**Levelfolge:** `data/level_order.tres` (Skript `scripts/levels/level_order.gd`)
listet die Level in Spielreihenfolge. Das globale System `LevelFlow` laedt
bei New Game das erste Level (Hauptszene ist seit Schritt 16 der
Titelbildschirm). Der Ausgang fuehrt zum naechsten Eintrag; nach dem
letzten folgen Ende und Abspann (Schritt 23). Liegt ein Level nicht in der Liste (z. B.
die Sandbox), fuehrt sein Ausgang zum ersten Level.

**Ausgang:** Schiebetuer 32 x 64 mit blinkendem gruenen Pfeil nach oben (das
naechste Level liegt eine Etage hoeher). Laeuft der Professor hinein, geht
die Tuer auf, er verschwindet (Steuerung gesperrt, Gefahren wirken nicht
mehr), der Bildschirm blendet ueber das Rastermuster ab, das naechste Level
laedt und blendet wieder auf (je Stufe 0,12 s, nur Palettenfarben).

- **EXIT-Schild (seit v0.84, Review):** Ueber der Tuer leuchtet ein Schild
  "EXIT" (gruene 3x5-Pixelbuchstaben, doppelt gross, dunkles Feld mit Rand
  `625565`, im Code gemalt in `level_exit.gd`), damit man den Ausgang nicht
  mit dem kaputten Fahrstuhl verwechselt.
- **Etagenanzeige (seit v0.84, Review):** Beim Wechsel in ein Level der
  Reihenfolge steht 1,1 s lang auf dem dunklen Bild: oben (klein) die
  geschaffte Etage mit ihren Klonen ("B7 cleared. Clones used: 3" bzw.
  "No clones needed!"), gross "FLOOR B6", darunter "Pizza: 6 floors up".
  Das erste Level der Reihenfolge ist die tiefste Etage (B = Anzahl der
  Level), das letzte B1; die Pizza wartet im Erdgeschoss. Ohne vorheriges
  Level (New Game, Continue) fehlt die obere Zeile; nach dem Tod und beim
  Weg zum Ende erscheint keine Anzeige. Klasse `FloorCard`
  (`scripts/ui/floor_card.gd`) im Abblend-Layer von `LevelFlow`, Texte in
  `dialogues/floors.json`. Test `tests/test_polish.gd`.

**Level (Stand 13.11.2026, linear):** Reihenfolge in `data/level_order.tres`:
`level_01` -> `level_02` -> `level_03` -> `level_04` -> `level_05`.

- `level_01` (Werkstatt, Tutorial): Klonstation links, dann in der
  Reihenfolge des Tutorials die Wandhinweise "A D Move", Fahrstuhl mit
  "E Interact", "SPACE Jump" vor einem 3 Tiles hohen Block (nur per
  Sprung), "SHIFT Hold: Time Shifter" und "WHEEL Change time". Rechts davon
  ist Platz fuer das erste Pflichtraetsel (entwirft der Nutzer), ganz
  rechts der Ausgang. Dicht als Wimmelbild dekoriert: Paneel-Rueckwand,
  Rohrleitungen mit Dampf, Werkbank, Werkzeugwaende, Regale, Tafeln,
  Zahnraeder, Generatoren, Teslaspulen, Computer, Roboterarme, Jetpacks,
  Glasroehren, Manometer, Kisten, Faesser, Kabel, Pizzakartons, Prototyp,
  Lampen (ca. 70 Requisiten); Hinweise auf hellen Schildern. Seit
  14.11.2026 zusaetzlich 18 weitere (Kaffeemaschine, Mikroskop,
  Papierkorb, Werkzeugkasten, Kaktus, Mini-Rakete, Leiter, Teleporter,
  Gehirn im Glas, Wanduhr, Buecherregal, Bauplan, Satellitenschuessel,
  Laserkanone, Kabelbuendel, Drohnen, Gasflaschen).
- `level_02`: baut der Nutzer (frueher `level_sentry_01`).
- `level_03` (Platzhalter): Starkstrom-Luecke (5 Tiles, ueberspringen) und
  ein Werfer am rechten Rand, der Projektile ueber den Boden schickt.
- `level_04` (Platzhalter): Raketen-Fahrt ueber eine 30 Tiles lange
  Starkstrom-Grube (auf den Geschuetzturm stellen, auf die Rakete steigen);
  Schrotthaufen "Radius" am Anfang. Ein automatischer Test faehrt es durch.
- `level_05` (Platzhalter): zwei versetzte Laser bis zur Decke, dann ein
  Magnetlift auf einen hohen Vorsprung mit dem Ausgang; Schrotthaufen
  "Form" am Anfang; blaue Rueckwand (Variante Elektro).
- Die Platzhalter ersetzt der Nutzer durch seine Level; neue Level legt der
  Baukasten als `level_NN` an.
- **Deko-Requisiten** (`scenes/objects/deco_prop.tscn`, Skript
  `scripts/objects/deco_prop.gd`): 35 Requisiten (seit 14.11.2026; neu:
  Mini-Rakete, Mikroskop, Satellitenschuessel, Kaffeemaschine und Gehirn im
  Glas, Wanduhr, Drohne, Teleporter animiert; Bauplan-Tafel,
  Werkzeugkasten, Gasflaschen, Buecherregal, Leiter, Laserkanone,
  Kabelbuendel, Kaktus, Papierkorb) aus dem Atlas
  `graphics/sprites/deco/deco_workshop.png` (Quelle `graphics/source/deco_workshop.aseprite`,
  Ausschnitte in `deco_workshop.json`). Im Inspector `prop` (Auswahlliste),
  `flip`, bei animierten `frame_time` und `start_offset`; die Animation
  laeuft mit der Zeitblase (Regel 17). Ursprung unten Mitte, keine
  Kollision, z_index -8. Je Requisit eine Voreinstellung in `scenes/deco/`
  und ein Eintrag in der Baukasten-Gruppe "Deko".
- **Rueckwand** (`graphics/tilesets/tileset_wall.tres`, Grafik
  `tileset_wall.png`): Metallpaneele aus 3 x 3 Teilen (Ecken mit Nieten,
  Kanten, Mitte), dazu Lueftungsgitter, Warnstreifen und Kabelkanal; ohne
  Kollision. Ebene `BackWall` in der Level-Vorlage (z_index -20). Varianten
  Labor (violett) und Elektro (blau mit Kupferspulen).
- **Hintergrund-Themen (14.11.2026, Wunsch des Nutzers):** je Level an der
  Wurzel waehlbar (Level-Wurzel anklicken, im Inspector Gruppe
  "Hintergrund"): `background_theme` Werkstatt, Fabrik, Chemieanlage,
  Elektrolabor, Magnetzentrum, Quantenlabor; `background_seed`
  (Startwert, anderer Wert = andere Anordnung), `background_density`
  (0,45), `tint_back_wall` (Rueckwand passend einfaerben, Muster bleibt).
  Im Editor sofort sichtbar (`scripts/levels/level.gd` ist ein Werkzeug).
  - Jedes Thema hat eine Wandfarbe (`tileset_wall.png` mit 6 Varianten zu
    je 4 Spalten: violett, blau, olivbraun, gruen, rot, lila) und 9
    Silhouetten (zusammen 54, `graphics/sprites/background/bg_silhouettes.png`,
    Quelle `graphics/source/bg_silhouettes.aseprite`): z. B. Zahnraeder,
    Werkzeug, Roboterkopf; Schlote, Foerderband, Kranhaken, Presse, Silo;
    Kolben, Destille, Molekuel, Blasen; Teslaspule, Strommast, Blitz,
    Platine; Hufeisenmagnet, Feldlinien, Kompass, Spule; Atom,
    Teilchenring, Quantencomputer, Wellenfunktion, Katzenkiste.
  - Die Silhouetten sind weiss gezeichnet und werden mit zwei dunklen,
    dezenten Palettenfarben des Themas eingefaerbt (wie eine Schattierung).
    Node `BackgroundScatter` in der Vorlage (z_index -15: vor der Rueckwand,
    hinter Deko und Objekten) verteilt sie zufaellig im Raster 128 x 112 px
    ueber die bemalte Flaeche, einzelne doppelt gross, teils gespiegelt.
  - Themen der Level: 1 Werkstatt, 3 und 4 Fabrik, 5 Elektrolabor; Level 2
    hat den Standard (Werkstatt).
  - Der Baukasten-Knopf "Rueckwand fuellen" nimmt die Farbe des Themas;
    "Rueckwand Elektro" ist entfallen.
- **Parallax (14.11.2026, Wunsch des Nutzers):** mehrere Hintergrund-Ebenen
  laufen langsamer als der Vordergrund (Node `ParallaxDriver` in der Vorlage,
  Faktoren im Inspector): tiefe Ebene `DeepBackground` 0,55 (Kabelstraenge,
  Gitter, Leitungen, Verteilerkaesten mit blinkenden LEDs; Muster aus der
  Position, Kacheln `graphics/tilesets/deep_background.png`, z_index -30),
  Rueckwand und Silhouetten 0,8, hintere Rohre 0,9. Ausgerichtet auf die
  Mitte der bemalten Flaeche: dort liegt alles genau wie im Editor gemalt.
  Sichtbar nur in Leveln, die groesser als ein Bildschirm sind.
- **Oeffnungen in der Rueckwand:** `BackWall.fill` laesst ganze Paneele
  (4 x 4 Tiles) weg (ca. 14 %, immer gleich verteilt), dahinter sieht man die
  tiefe Ebene. Gefuellt wird 16 Tiles ueber die bemalte Flaeche hinaus (auch
  hinter dem Boden), damit beim Verschieben keine Luecken entstehen. Alle
  Level und die Vorlage sind neu gefuellt.
- **Wandhinweis:** Einstellung `plate` (Standard an): helles Schild hinter
  Tasten und Wort; z_index -7 (vor der Deko). Seit v0.84 erscheint neben
  "+" auch "/" (fuer "oder") als Zeichen ohne Tastenrahmen.
- **Warnstreifen abschaltbar (seit v0.84, Review):** Level-Wurzel
  `back_wall_stripes` (Standard an). Aus in Level 3 und 4 (Starkstrom-
  Boden): Beim Start ersetzt das normale Wandmuster die Warnstreifen der
  Rueckwand, damit Deko-Streifen nicht wie die Gefahr aussehen.
- **Testszenen:** Die automatischen Tests nutzen eigene, eingefrorene
  Szenen in `scenes/test/fixtures/` (`fixture_objects` = alter Stand des
  Testlevels, `fixture_level_a/b` = kleine Level aus der Vorlage). Sie sind
  nicht im F1-Menue und gehoeren nicht zu den Leveln des Spiels. Jedes Level
  der echten Reihenfolge wird nur darauf geprueft, dass es laedt und
  Klonstation, Ausgang, Professor und Kamera hat.

**Erstes Level: Tutorial in der Werkstatt (festgelegt am 10.11.2026)**

Ein gefuehrtes Tutorial mit langsam steigender Schwierigkeit:

1. **Laufen:** An der Wand im Hintergrund sind die Tasten A und D
   aufgemalt, darunter "Move".
2. **Interagieren:** Am Fahrstuhl steht der Hinweis E zum Interagieren. Mit
   E erscheint die Sprechblase zur geroesteten Keycard.
3. **Springen:** seit v0.65 in Level 2 (Leertaste mit "Jump" ueber der
   Klonstation). Die Werkstatt ist seit v0.65 ein kleiner Raum (36 x 17
   Tiles, halbe Hoehe und 60 % der Breite, Kamera-Zoom 2) ohne Hindernis
   und ohne sichtbare Klonstation (`station_visible = false`; sterben kann
   man dort nicht).
4. **Time Shifter:** Level 3 (Schrotthaufen am Anfang, Hinweis
   "SHIFT + WHEEL DOWN / Slow down time"); "schnell" in Level 5 (Hinweis
   "SHIFT + WHEEL UP / Speed up time"). Level 4 hat keinen Hinweis.
5. **Erstes Pflichtraetsel = Level 2 (Raketenregen, vom Nutzer, seit
   v0.63 direkt nach der Werkstatt; frueher `level_06`, mit dem alten
   `level_02` getauscht):** 16 Werfer an der Decke (alle 48 px, um 90 Grad
   gedreht) schiessen nach unten. Seit v0.65 (Wunsch des Nutzers): Takt je
   Werfer zufaellig 2 bis 4 s, erster Schuss 1 bis 2 s; der Time Shifter
   ist hier noch gesperrt. Ein Scan ueber 300 Startzeitpunkte (0 bis 30 s,
   einfach durchrennen) fand nur 3 Treffer (8,1 / 10,5 / 20,9 s): sehr
   knapp. Test `tests/test_level02.gd`.

**Level 7 und 8, Uhren-Raetsel (seit v0.71, Idee des Nutzers):** Zwei
gleich schnelle Zeitschaltuhren (4 s, `repeat`, `autostart`, Uhr 2 um
1,6 s versetzt) loesen bei jedem Ablauf je einen Deckenwerfer aus
(`fire_on_signal`). Die Raketen treffen zwei Trefferflaechen; ein
Gleichzeitig-Schalter oeffnet die Tuer zum Ausgang nur, wenn beide
hoechstens 0,3 s auseinander treffen. Loesung: neben eine Uhr stellen (die
andere ausserhalb der Blase) und sie verlangsamen bzw. beschleunigen, bis
beide im Gleichtakt sind (langsam etwa 2,2 s). Level 8 ist eine Kopie von
Level 7 mit dem Schrotthaufen "Form" am Anfang. Test
`tests/test_level07.gd` (beide Level). Level 8 (Umbau des Nutzers, v0.79): die zwei
Uhren stehen oben auf dem grossen Block; linke Uhr zum linken Werfer,
rechte zum rechten, rechte Uhr 1,6 s versetzt.
Seit v0.73 (Umbau des Nutzers) hat Level 7 drei Uhren und drei Werfer:
die linke Uhr (x 408) gehoert zum linken Werfer (744), die mittlere (472)
zum mittleren (824), die rechte (536) zum rechten (904); Versatz links
1,2 s, Mitte 0, rechts 2,4 s. Die mittlere Uhr laesst sich mit dem
Startradius nicht allein erfassen; man bringt die linke und die rechte
Uhr von aussen her in ihren Takt. In Level 8 waren die zwei Uhren ueber
Kreuz verdrahtet (jetzt links zu links). Die senkrechten hinteren Rohre
halten Abstand zu Spielelementen.

**Deko Level 2 bis 8 (seit v0.71):** je Level eigenes Hintergrund-Thema
(2 Chemie, 3 Fabrik, 4 Quanten, 5 Elektro, 6 Magnet, 7 Werkstatt, 8 Chemie)
mit eigener Saat; die Musik bleibt wie vorher (im Inspector fest
eingetragen). Requisiten am Boden, an der Wand und unter der Decke
(Knoten `DecoAuto*`, ohne Kollision) sowie hintere Rohre ohne Kollision.
Sie halten Abstand zu Spawn, Ausgang, Gefahren und Bahnen von Laser,
Pendel, Werfern und Plattformen; kein grosses Zahnrad (wirkt wie ein
Saegeblatt) und in Level 7/8 keine Wanduhr (Verwechslung mit den
Zeitschaltuhren). Das Spiel selbst ist unveraendert.

**Level 9 (seit v0.86):** Die Lichtschranke oeffnet die Tuer (Aktion
"einschalten", bleibt offen). Level 10 (seit v0.87) ebenso; dort
stehen alle vier Upgrades in `required_upgrades`. Test
`tests/test_level09.gd` (beide Level).

**Level 10, Laser (seit v0.89, Wunsch des Nutzers):** Der Laser brennt
dauerhaft (`always_on`) und geht nur aus, wenn beide Raketen gleichzeitig
(hoechstens 0,3 s auseinander) auf die zwei Trefferflaechen schlagen:
Gleichzeitig-Schalter `SyncGate` (Aktion "ausschalten", `one_shot` aus)
ueber den Trefferflaechen. Nach 10 s geht er von selbst wieder an
(`reactivate_after`, mit Warnung). Test `tests/test_level10.gd`.

**Level 10, Tuer (seit v0.90, Wunsch des Nutzers):** Die Tuer faehrt beim
Oeffnen 208 px nach oben (`travel`, `move_time` 0,8 s) und verschwindet in
einem Wandstueck (`DoorPocket`, 1 x 5 Kacheln) oberhalb beider
Raketenbahnen; offen blockiert sie keine Rakete mehr.

**Level-Themen (seit v0.81, Wunsch des Nutzers):** Aus den sechs
Rueckwand-Stilen sind sechs Themen geworden, die von Level zu Level reihum
wechseln: 1 Werkstatt, 2 Fabrik, 3 Chemie, 4 Elektro, 5 Magnet, 6 Quanten,
7 wieder Werkstatt, 8 Fabrik, 9 Chemie. Je Thema passen Rueckwand,
Silhouetten, Umgebungsgeraeusch und Requisiten zusammen:

| Thema | Boden | Wand |
| --- | --- | --- |
| Werkstatt | Werkbank, Regal, Werkzeugkiste, Kisten, Pizzakartons, Kaffee, Prototyp, Jetpack, Kaktus, Muelleimer, Buecherregal, Mikroskop | Werkzeugwand, Tafel, Bauplan, Wanduhr |
| Fabrik | Foerderband, Palette mit Kisten, Oelfaesser, Fass, Kiste, Gasflaschen, Roboterarm, Generator, Werkzeugkiste | Warnschild, Messgeraete, Werkzeugwand |
| Chemie | Tisch mit Kolben, Chemiefass, Abzug, Destille, Roehre, Hirn im Glas, Mikroskop, Gasflaschen | Gefahrenschild, Tafel, Messgeraete |
| Elektro | Transformator, Kabeltrommel, Batterien, Teslaspule, Generator, Konsole | Sicherungskasten, Hochspannungsschild, Messgeraete |
| Magnet | Hufeisenmagnet, Spulenturm, Metallreste, Gewichte, Roboterarm, Konsole, Kiste | Kompass, Messgeraete, Bauplan |
| Quanten | Quantenrechner, Energiekammer, Hologramm, Kryotank, Teleporter, Konsole | Wellen-Monitor, Bauplan |

Decke: Lampen und haengende Kabel. Die 24 neuen Requisiten (Fabrik bis
Quanten) liegen im zweiten Atlas `graphics/sprites/deco/deco_themes.png`
(+ `.json`, Quelle `graphics/source/deco_themes.aseprite`), erzeugt mit
`tools/make_deco_themes.py` (Pixelart in Palettenfarben, 14 davon animiert);
`DecoProp` liest beide Atlanten, im Baukasten stehen sie unter Deko. Verteilt
werden sie mit `tools/decorate_levels.py <Levelnummern>` (Knoten
`DecoAuto*`, wiederholbar; Level 1 ist von Hand dekoriert und bleibt). Die
Musik der Level bleibt, wie sie eingetragen ist. Level 9 hat erst Thema und
Schrotthaufen, Deko folgt, wenn es gebaut ist.

**Baustein Wandhinweis (umgesetzt in Schritt 16a):** Objekt, das der
Nutzer per Drag-and-drop ins Level zieht (`scenes/objects/wall_hint.tscn`,
Node = Mitte oben). Im Inspector: `keys` (Beschriftungen der Tasten, z. B.
"A", "D" oder "SPACE", "SHIFT"), `text_id` (Wort aus `dialogues/hints.json`:
`hint_move`, `hint_jump`, `hint_interact`, `hint_time_shifter`,
`hint_time_slow`, `hint_time_fast`,
`hint_time_wheel`; leer = kein Wort) und `paint` (Wandfarbe: dunkel, hell,
gelb, rot, blau, alle aus der Palette). Aufgemalt wirken die Tasten durch
Umriss und Schrift in Wandfarbe. Liegt hinter allem (z_index -10), keine
Kollision, im Editor sofort sichtbar.

**Baustein Fahrstuhl (umgesetzt in Schritt 16a):** `scenes/objects/elevator.tscn`
(Node = Boden, Mitte der Tuer; 64 x 80 mit Keycard-Leser rechts, dessen
Lampe rot blinkt). Steht der Professor davor, erscheint die E-Anzeige; E
laesst ihn den Text `text_id` sagen (Standard `speech_elevator_keycard`).

**Grundbaustein Interagieren (Schritt 16a):** `scripts/objects/interactable.gd`
(Klasse `Interactable`, Area2D, erkennt Ebene 2). Steht der lebende
Professor im Bereich, schwebt bei `prompt_offset` eine weisse Tastenkappe
"E" leicht auf und ab; E ruft `_on_interact()` auf und sendet
`interacted`. Kuenftige Objekte zum Interagieren erben davon. Tastenkappen
zeichnet `scripts/ui/key_cap.gd` (Breite passt sich der Beschriftung an).

**Umgesetzt (13.11.2026, Wunsch des Nutzers: Rohre sowie Wand- und
Bodenelemente in den Baukasten):**

- **Rohre:** `graphics/tilesets/tileset_pipes.tres` (Grafik
  `tileset_pipes.png` 128 x 64, Quelle `graphics/source/tileset_pipes.aseprite`,
  Platzhalter in Palettenfarben). 16 Kacheln je Variante, eine je
  Kombination der vier Anschluesse (Enden mit Kappe, Gerade mit Ring, Ecken,
  T-Stuecke, Kreuzung mit Muffe). Terrain-Set "Seiten passend" mit zwei
  Terrains: "Rohr vorn (Kollision)" in Kupfer (Kollision in Rohrform, 10 px
  dick, Ebene 1; seit v0.68 auch an Muffen, Ecken und T-Stuecken nur 10 px,
  damit man ohne Springen ueber Rohrkanten laeuft, Test `tests/test_pipes.gd`) und "Rohr hinten (Deko)" dunkel, ohne Kollision. Die
  Level-Vorlage hat die Ebenen `PipesBack` (hinter allem, z_index -5,
  Kollision aus) und `PipesFront`. Gemalt wird ueber die Mal-Knoepfe im
  Baukasten. Erzeugt per Skript; neu erzeugen statt von Hand aendern, bis
  die echte Grafik kommt (Schritt 19).
- **Dampfaustritt** (`scenes/objects/steam_vent.tscn`): Dampfwolken (weiss,
  hellgrau, grau) im Takt (`interval`, `puff_time`, `start_offset`),
  Richtung und Reichweite einstellbar, laeuft mit der Zeitblase (Regel 17),
  keine Kollision. Im Editor eine Vorschau-Wolke.
- **Wand- und Bodenelemente** (`scripts/objects/terrain_block.gd`): fester
  Block (StaticBody2D, Ebene 1) aus den Gelaende-Tiles, Groesse
  `size_tiles` in Tiles, `style` Boden (Kante oben, Fuellung) oder Block,
  `one_way` = von unten durchspringbar. Vier Voreinstellungen: Boden 6 x 2,
  Wand 1 x 6, Block 2 x 2, Steg 4 x 1 (durchspringbar). Ursprung links oben,
  im Editor sofort in Groesse sichtbar.

**Grafik Schritt 19 (13.11.2026):**

- Gelaende-Tiles neu gezeichnet (Datei und Anordnung unveraendert, damit
  alle Level und die Wand- und Bodenbausteine sie sofort nutzen):
  Bodenplatte mit heller Metallkante und Nieten, dunkle Fuellplatten,
  Stahlblock mit Fase und Kreuzstrebe. Dateinamen bleiben
  `tileset_placeholder.*` (Umbenennen wuerde alle Level beruehren).
- Werfer als gepanzerter Geschuetzturm mit Rohr, Warnstreifen und
  Warnlampe; das Fenster fuer den Ladebalken liegt an derselben Stelle.
- Projektil als Rakete: Rumpf mit Ringen und Warnzeichen, rote Spitze,
  Flossen, Duese; oben flach (man faehrt darauf mit).
- Rueckwand: Die Level-Vorlage bringt die Paneelwand schon fuer den
  Standardraum mit. Nach dem Umbauen eines Raums fuellt der Baukasten-Knopf
  "Rueckwand fuellen" sie passend nach (`scripts/levels/back_wall.gd`:
  Platten 4 x 4, Warnstreifen ueber dem Boden, Kabelkanal 9 Tiles darueber,
  vereinzelt Lueftungsgitter; mit Strg+Z rueckgaengig).

**Baustein Rohre, Tileset (Planung, 10.11.2026):** Rohre mit Dampf als Bau- und
Dekoelement, kein eigenes Jump-and-Run-Element. Das Tileset erstellt die
KI, der Nutzer malt damit im Level.

- Groesse: 16 x 16 px pro Tile, das Rohr fuellt etwa ein Tile.
- Automatisches Verbinden als Terrain im Tileset von Godot (Autotiling):
  Beim Malen werden Geraden, Ecken, T-Stuecke, Kreuzungen und Enden
  automatisch passend gewaehlt.
- Zwei Varianten: **Vordergrund** mit Kollision (Ebene 1 "world"), nutzbar
  als Wand oder Plattform; **Hintergrund** ohne Kollision, reine Deko hinter
  der Spielebene.
- Grafik: Palette Resurrect 64, Pixel Art, Quelle als `.aseprite`. Dampf
  optional leicht animiert.
- Name: `tileset_pipes`.

| Level | Thema / Hintergrund | Song | Neue Elemente | Besonderheit |
| --- | --- | --- | --- | --- |
| [1] | [ ] | [ID] | [ ] | [ ] |

Offene Punkte:

- Konkrete Levelstruktur und Anzahl der Level.
- Auswahl weiterer Themenbereiche (bisher zwei plus Werkstatt).
- Fruehere Strukturidee "unten Grundlagen (Timer, Plattform, Pendel), Mitte
  Projektile und Formregler, oben Kombinationen mit Synchron-Raetsel und
  Projektilwand als Finale" passt nicht zur festgelegten Reihenfolge
  (Projektile zuerst) und muss angeglichen werden.

### 2.10 Zusammenspiel der Mechaniken

Die Zeitblase ist das einzige Werkzeug des Spielers; alle Objekte aus 2.4
reagieren darauf. Die Formregler (per Upgrade) erlauben, gezielt einzelne
Objekte zu erfassen, was Synchron-Raetsel und Projektilwand erst moeglich
macht. Luecke: Beschleunigen ist bisher selten der Hauptzweck (siehe 2.4).

---

## Kapitel 3: Story

> **Ausfuellhinweis:** Wird die Handlung lang (viele Szenen, Dialogablaeufe),
> kommt sie in eine eigene Datei (`story.md`), hier bleibt eine Kurzfassung
> mit Verweis.

### 3.1 Setting

Das unterirdische Labor eines verrueckten Erfinders, aufgeteilt in
Forschungsbereiche auf mehreren Etagen. Der Professor hat zu viele
Sicherheitsvorkehrungen und Fallen eingebaut; normalerweise schaltet er sie
mit seiner Keycard unscharf. Grundstimmung: durchgehend humorvoll.

### 3.2 Spielfigur(en)

| Figur | Name im Code | Rolle | Charakter / Ziel | Faehigkeit |
| --- | --- | --- | --- | --- |
| Der Professor (Erfinder) | `professor` | Spielfigur | Verpeilt und verballert; will nach oben zu seiner Pizzalieferung | Time Shifter (Zeitblase) |

Aussehen: bewusst verpeilt und verballert gestaltet; der Humor soll schon im
Sprite stecken.

### 3.3 Antagonist

Kein klassischer Gegenspieler: Der Professor ist Opfer seines eigenen
Labors und seiner eigenen Fallen. Ausloeser: Beim ersten Test des Time
Shifters zerstoert ein elektromagnetischer Impuls (EMP) den Chip seiner
Keycard, sodass er die Fallen nicht mehr abschalten kann.

### 3.4 Weitere Figuren und NPCs

[keine festgelegt]

### 3.5 Story-Bogen

Ziel und Motivation (festgelegt): Der Professor hat Pizza bestellt und muss
von ganz unten im Labor nach oben, um die Lieferung entgegenzunehmen. Die
zerstoerte Keycard ist das Hindernis, die Pizza der Antrieb.

1. **Intro-Sequenz** (Konzept festgelegt am 10.11.2026; ersetzt den
   frueheren Entwurf):
   - **Form:** Comic zum Durchklicken, **kein Text**. Nur Bilder und
     vereinzelte Emoji-Sprechblasen (z. B. Pizza-Symbol).
   - **Bilduntertexte (seit v0.76, Wunsch des Nutzers):** Damit man die
     Handlung besser versteht, steht unter jedem Panel von Intro und Ende
     ein kurzer Satz im Comic-Kasten (hell, dunkler Rand); Dialogzeilen in
     Anfuehrungszeichen. Ersetzt "kein Text". Texte in
     `dialogues/comic.json` (englisch, Kennung = Panel, z. B.
     `intro_s1_left`, `ending_e3`; leer = kein Kasten, so beim Fahrstuhl
     `ending_e4`). Klasse `ComicCaption` (`scripts/ui/comic_caption.gd`)
     haengt den Kasten unter das Panel. Die Tastenhinweise im Intro sitzen
     dafuer tiefer. Test `tests/test_comic.gd`.
   - Geteilte Szenen bauen sich Klick fuer Klick auf: Erst erscheint das
     linke Panel, beim naechsten Klick das rechte. Das linke Panel bleibt
     stehen, bis zur naechsten Szene weitergeklickt wird.
   - **Standbilder (seit v0.67, Entscheidung des Nutzers, 26.11.2026):**
     Die Panels sind nicht mehr animiert, damit der Stil einheitlich bleibt
     (ersetzt die fruehere Schleife aus 2 bis 3 Frames). Beim Erscheinen
     ploppen sie kurz auf.
   - Danach startet direkt das Spiel in der Werkstatt.
   - **Zeichenstil (seit v0.67):** detaillierte Pixelart, erzeugt vom
     Nutzer mit Retro Diffusion (ersetzt den handgezeichneten Stil von
     v0.60). Schmaler Pinselrahmen: aussen 1 px Linie `625565`, darin 2 bis
     3 px Tusche `2e222f`, abschnittsweise unruhig. Nur Palettenfarben. Die
     Panels liegen als Aseprite-Dateien in `graphics/source/comic/` und
     koennen dort weiter von Hand bemalt werden (Sync, siehe 1.8).
   - **Szenen:**
     1. *Pizza-Bestellung* (geteilt, Trennwand in der Mitte): Links
        telefoniert der Erfinder, Sprechblase mit Pizza-Emoji. Rechts nimmt
        der Lieferdienst die Bestellung entgegen.
     2. *Schweissen:* Der Erfinder schweisst am Time Shifter. Der Spieler
        soll verstehen, dass er an einer Zeitmaschine baut.
     3. *Keycard und Lieferwagen* (geteilt): Links zerstoert ein
        elektrischer Impuls des Time Shifters die Keycard. Rechts faehrt ein
        Transporter mit Pizza-Symbol zum Labor.
     4. *Ankunft* (geteilt): Rechts klingelt der Lieferdienst am Eingang zum
        unterirdischen Labor. Links erschrickt der Professor: Ohne Keycard
        kommt er nicht hoch und muss durch seinen eigenen Einbrecherschutz,
        also das Testareal mit den Fallen.
   - **Im Spiel danach:** Die Werkstatt hat einen Fahrstuhl. Interagiert der
     Spieler damit (E), erscheint eine Sprechblase des Professors: Keycard
     geroestet, Fahrstuhl nicht nutzbar. So wird ohne Text im Intro klar,
     warum der Fahrstuhl nicht geht.
   - **Umgesetzt (Schritt 22, 13.11.2026):** `scenes/ui/intro.tscn`
     (Skript `scripts/ui/intro.gd`), erscheint nach New Game. Panels in
     `graphics/intro/` (halb so gross gezeichnet und doppelt angezeigt;
     geteilte Panels 220 x 180, breites Panel 450 x 180; seit v0.67 ein Bild
     je Panel, mehrere Bilder liefen mit 0,28 s pro Bild). Ablauf in 7
     Schritten: Szene 1 links, dann rechts; Szene 2 breit; Szene 3 links,
     dann rechts; Szene 4 erst rechts (Bote klingelt), dann links (Professor
     erschrickt), damit die Reihenfolge der Handlung stimmt. Weiter mit
     Leertaste, Enter, Sprung oder Mausklick (0,25 s Eingabesperre je
     Schritt), Esc ueberspringt das ganze Intro. Unten rechts zeigen
     Tastenkappen ohne Text, wie es weitergeht. Danach startet das erste
     Level der Reihenfolge.
   - **Aseprite-Quellen (14.11.2026, Wunsch des Nutzers):** Jedes Panel von
     Intro und Ende liegt als eigene Datei in `graphics/source/comic/`
     (`intro_s1_left.aseprite` ... `ending_e3.aseprite`), seit v0.67 mit
     drei Ebenen "Hintergrund" (Bild aus Retro Diffusion), "Effekte"
     (Sprechblase in s1_left, sonst leer) und "Rahmen" (Pinselrahmen) und
     einem Frame. Alle elf Dateien stehen im Aseprite-Sync
     (`data/aseprite_sync.cfg`, Eintraege ohne `frames` = nur Sheet): Beim
     Speichern in Aseprite wird das Sheet nach `graphics/intro/` bzw.
     `graphics/ending/` exportiert. Die Panelgroesse bleibt fest (geteilt
     220 x 180, breit 450 x 180); Frames duerfen hinzukommen oder wegfallen,
     das Spiel liest die Bilderzahl aus der Breite des Sheets.
   - **Comic-Panels mit Retro Diffusion (v0.67, 26.11.2026):** Der Nutzer
     hat alle elf Panels mit Retro Diffusion erzeugt (RD Core, Style
     default, Panelgroesse direkt 220 x 180 bzw. 450 x 180, Palette
     Resurrect 64, Remove Background aus; Prompts auf Englisch, nur Inhalt
     beschreiben, Figuren-Baustein in jedem Prompt gleich). Die Animationen
     von Retro Diffusion (Custom Action) wurden verworfen. Bilder, die
     4-fach vergroessert aus dem Editor kamen, hat die KI verlustfrei
     verkleinert und fremde Farben auf die naechste Palettenfarbe gesetzt
     (CIELAB, bei hellen Farben zaehlt die Helligkeit nur halb, damit
     Farbton und Saettigung erhalten bleiben).
     - Referenzbilder: `graphics/source/comic/retro_diffusion_refs/`
       (Professor-Sprite und Werkstatt-Deko vergroessert, Palette als Bild,
       s2 als Leitbild fuer Figur und Labor, s1_right als Vorlage fuer den
       Boten; `ref_5_time_shifter_panel.png` = altes Bedienfeld in
       1-facher Groesse 440 x 152, Vorlage fuer das Gehaeusebild, siehe
       2.3; `ref_6_nameplate_area.png` = Ausschnitt fuer ein Namensschild
       (verworfen); `ref_7_time_shifter_tall_layout.png` = Entwurf 440 x 184
       mit Schild "TIME SHIFTER 3000" ueber die ganze Breite, Vorlage fuer
       ein neues, hoeheres Gehaeuse).
     - Originale als Backup: `graphics/source/comic/retro_diffusion_originals/`
       (`<panel>_original.png`, verworfene Animationen als
       `_original_anim.gif`).
     - Beide Ordner haben eine `.gdignore`: Godot importiert sie nicht, und
       `check_palette.gd` ueberspringt sie.
2. **Werkstatt** (Level 1, Start), dann Level 2, 3 ... bis zum letzten
   Level (siehe 2.9; Bereiche seit 13.11.2026 gestrichen).
3. **Ende und Abspann:** Nach dem letzten Level nimmt der Professor oben die
   Pizza entgegen und faehrt mit dem Fahrstuhl zurueck ins Labor. Die
   Fahrstuhlfahrt nach unten ist der Abspann (Credits laufen waehrend der
   Fahrt); dabei isst er genuesslich seine Pizza. **Pointe (neu, festgelegt
   am 10.11.2026):** Nachdem er oben die Pizza abgeholt hat, haelt er die
   Keycard an den Fahrstuhl, und sie funktioniert doch: Sie war nie kaputt.
   Er faehrt mit der Pizza nach unten, waehrend der Abspann laeuft.
   (Ersetzt die alte Pointe "Eigentlich haette er die ganze Zeit den
   Fahrstuhl nehmen koennen".)
   - **Umgesetzt (Schritt 23, 13.11.2026):** `scenes/ui/ending.tscn` (Skript
     `scripts/ui/ending.gd`), erscheint nach dem letzten Level der
     Reihenfolge (ersetzt den vorlaeufigen Endbildschirm). Comic ohne Text in
     drei Schritten (Bilder in `graphics/ending/`): Pizza-Uebergabe am
     Bunker-Eingang; Professor haelt die Keycard an den Leser, die Lampe
     springt auf Gruen; Nahaufnahme, Kinnlade faellt. Weiter mit Klick/Taste
     oder automatisch nach 4 s. Danach Fahrstuhlfahrt nach unten: links isst
     der Professor seine Pizza (Etagenanzeige laeuft nach unten), rechts
     laufen die Credits (`dialogues/credits.json`, nur das Pseudonym
     "Nidrakon"; Engine, Werkzeuge, Palette Resurrect 64 von Kerrie Lake,
     Code-Assistent, zwei Gags). Am Ende "THE END" und "Clones used: N"
     (Klon-Nummer aus dem Spielstand), eine Taste fuehrt zum Titel. Esc
     springt sofort ans Ende. Setzt die Marke `story_finished`.
   - **Fahrstuhl wieder da (seit v0.69, Wunsch des Nutzers):** Die neuen
     Comic-Panels (v0.67) hatten das Fahrstuhl-Panel durch die Nahaufnahme
     ersetzt. Jetzt: Comic e1, e2 links/rechts, e3 (Nahaufnahme, Pointe),
     dann e4 = Fahrstuhl nach unten (das alte Panel, 3 Bilder,
     `graphics/ending/ending_e4.png`, Quelle
     `graphics/source/comic/ending_e4.aseprite`, im Aseprite-Sync). Die
     Kabine ruckelt leicht, daneben laufen die Credits. Mit dem "Ding"
     startet Song 6 (Fahrstuhlmusik); im Comic davor laeuft seit v0.72
     Song 9 "The Keycard" (vorher ohne Musik), Ueberblendung zu Song 6. Test
     `tests/test_ending.gd`.
   - **Neues Fahrstuhl-Panel (v0.81, 27.11.2026, Wunsch des Nutzers):** e4
     stammt jetzt aus einer Animation von Retro Diffusion (16 Bilder, Original
     als `ending_e4_original_anim.gif` bei den Backups). Die KI hat daraus
     einen Ablauf von 40 Bildern gebaut: Biss (0,75 s), Pizza wegziehen, dann
     etwa 5,7 s Kauen in vier leicht verschiedenen Runden (mal schneller, mal
     langsamer, mit kurzen Pausen), danach der naechste Biss; eine Schleife
     dauert gut 7 s. Damit nichts flimmert, kommen nur Kopf, Pizza und Haende
     aus den Animationsbildern, Kabine und Koerper aus einem festen Bild. Die
     Etagenanzeige zeigt einen klaren roten Pfeil nach unten (von der KI
     gezeichnet). Rahmen wie bei den anderen Panels.
   - **Bilddauern aus Aseprite:** `ending.gd` liest die Dauer jedes Bilds
     aus `ending_<Panel>.json` (Export des Aseprite-Sync). Wer in Aseprite
     die Dauer eines Frames aendert, aendert sie also auch im Spiel. Fehlt
     die JSON, gilt `FRAME_TIME` (0,28 s). Die Dateien in
     `graphics/intro/` und `graphics/ending/` stehen deshalb im
     Include-Filter beider Export-Vorlagen (vorher fehlten dort auch
     `intro_panels.json` und `ending_panels.json`).
   - **Kabine schaukelt (v0.81, seit v0.85 fluessig wie im Auto):** Nur der
     Bildinhalt bewegt sich, der Comic-Rahmen bleibt stehen. Dafuer
     exportiert der Aseprite-Sync `ending_e4` ohne die Ebene "Rahmen" und
     den Rahmen getrennt als `ending_e4_frame.png`; `ending.gd` legt ihn
     unbewegt darueber (gilt fuer jedes Panel mit `_frame.png`). Der Inhalt
     schaukelt gleichmaessig aus zwei Schwingungen (1,4 Hz und 3,3 Hz,
     zusammen hoechstens 0,5 Bildpixel = 1 Bildschirmpixel; Konstanten
     `RIDE_RANGE` und `RIDE_WAVES`). Der Shader
     `scripts/ui/pixel_shift.gdshader` verschiebt um Bruchteile eines
     Pixels und haelt die Kanten scharf: Nur an der Grenze zweier
     Bildpixel mischt er die beiden Nachbarfarben ueber einen
     Bildschirmpixel. Diese Mischfarben entstehen nur beim Zeichnen, in
     Grafiken und Code stehen weiter nur Palettenfarben.

Verworfene Alternativen: nur Keycard ohne Pizza-Motivation; Tier als
Spielfigur (Schildkroete, Hase, Faultier, Laborratte); Keycard zerfaellt
durch Alterung (unrealistisch bei Plastik).

### 3.6 Ton und Schreibstil

- Grundton der Texte: durchgehend humorvoll, selbstironisch.
- Stimme des Professors: droppt zufaellige lustige Sprueche, gern mit
  Verweis auf seine krassen Erfindungen (z. B. das Exoskelett), was
  nebenbei die Welt ausbaut; dazu selbstironische Kommentare zu den
  eigenen Fallen.
- Beispielsprueche (deutsche Entwuerfe; im Spiel frei auf Englisch, siehe
  1.6):
  - "Ohne Exoskelett haette ich den Sprung aber nicht ueberlebt."
  - "Gut, dass ich meine Knochen mit Titan verstaerkt habe."
  - "Die Klonstation war meine beste Idee. Na gut, die zweitbeste nach dem
    Pizza-Teleporter, der leider nie funktioniert hat."
  - "Notiz an mich: Selbstschussanlagen erkennen keine Gesichter. Nur
    Keycards."
  - "Meine Antigravitationsschuhe waeren jetzt praktisch. Liegen leider oben
    neben der Haustuer."
  - "Diese Brille mit Roentgenblick haette mir hier echt geholfen. Wo hab
    ich die nur hingelegt?"
  - "Mein Kaffee-Beschleuniger hat uebrigens auch mal so angefangen."
  - "Nummer 47, auf ein Neues." (Respawn)
- Spoiler: [offen; Vorschlag: die Keycard-Pointe am Fahrstuhl nicht auf der
  Store-Seite verraten].
- Uebersetzung: Spieltexte nur auf Englisch; deutsche Entwuerfe frei statt
  woertlich uebertragen, Wortwitz und Ton erhalten.

---

## Kapitel 4: Aufgabenliste (Schritt fuer Schritt)

### 4.1 Umfang der ersten spielbaren Version (Vertical Slice)

Fest eingeplant (Reihenfolge und Schritte folgen in 4.4):

- Titelbildschirm mit New Game, Continue und Beenden (siehe 2.5).
- Speichern: automatisch zu Beginn jedes Levels (siehe 2.7).
- Level-Builder: alle Spielelemente als Drag-and-drop-Bausteine (siehe 2.9).
- F1-Entwicklermenue mit Teleport, Unsterblichkeit, Level-Direkteinstieg und
  allen Upgrades; im Release-Build deaktiviert (siehe 1.9).

Vertical Slice (Ziel: 17.11.2026): Titelbildschirm, Speichern, Werkstatt
und die ersten Level durchspielbar, mit allen
Grundsystemen (Bewegung, Zeitblase, Bedienfeld, Tod/Klonstation,
Projektile, Schalter, Upgrades). Grafik darf noch Platzhalter sein.

Bewusst spaeter:

- Endgueltige Grafik, Intro, Abspann, Ton und Musik (ab Meilenstein 3).
- Elemente aus dem Ideenpool Beschleunigung (2.4), nur wenn Zeit bleibt.
- Controller- und Touch-Steuerung (nicht geplant).

### 4.2 Festlegungen vor der Umsetzung

- Tod und Checkpoint: Klonstation am Levelanfang (2.6).
- Speichern: ein Spielstand, automatisch am Levelanfang (2.7).
- Freischalten der Regler ueber Schrotthaufen (2.3).
- Sprueche als Sprechblase ueber dem Professor (2.8).

### 4.3 Verbindliche Arbeitsweise beim Abarbeiten der Liste

**Standard: ein Schritt nach dem anderen**

- Die KI bearbeitet genau den Schritt, den der Nutzer freigibt.
- Danach stoppt sie und wartet. Der Nutzer testet, gibt Anmerkungen, und
  Anpassungen erfolgen noch am selben Schritt.
- Erst wenn der Nutzer zufrieden ist, wird committet (siehe 1.4).
- Der naechste Schritt beginnt erst nach einem ausdruecklichen **Go**.

**Block-Modus (auf Ansage des Nutzers)**

- Der Nutzer kann mehrere Schritte auf einmal freigeben ("Schritte 12 bis
  16", "fahre fort"). Die KI arbeitet sie dann selbststaendig ab, trifft
  noetige Entscheidungen nach bestem Wissen und listet am Ende jede Annahme
  einzeln zur Pruefung auf.
- Am Ende eines Blocks: eine gemeinsame Testliste fuer alle Schritte.

**Sammel-Rueckmeldungen**

- Rueckmeldungen des Nutzers kommen oft als nummerierte Liste. Die KI
  arbeitet alle Punkte ab und meldet je Punkt, was sie getan hat oder warum
  nicht.
- Sagt der Nutzer "teste ich spaeter", kommt der Punkt auf die Liste
  **Noch zu testen** in 5.1 und erscheint in der naechsten Testanleitung.

**Pflege der Liste**

- Erledigte Schritte werden abgehakt (`- [x]`).
- Nummern werden nie neu vergeben. Ein eingeschobener Schritt bekommt einen
  Buchstaben (`12a`); Nachbesserungen stehen in Klammern am Schritt.
- Aenderungen gegenueber dem Plan werden am Schritt vermerkt ("geaendert:
  ...").
- Neue Vorhaben nach dem Vertical Slice kommen als **Ausbaustufe** mit
  eigener Ueberschrift dazu.

### 4.4 Die Liste

Zeitplan mit Meilensteinen (Abgabeschluss 01.12.2026, 22:37). Die Daten
sind Zielmarken; liegt ein Meilenstein deutlich zurueck, wird der Umfang
gekuerzt, nicht der Puffer.

**Meilenstein 1: Fundament (Ziel 10.11.)**

- [x] 1. Projekt anlegen, Projekteinstellungen setzen (1.3: Aufloesung,
  Skalierung, Texturfilter, Renderer, Physik-Interpolation) und die
  Ordnerstruktur aus 1.5 erstellen. (Ordnerstruktur bereits am 01.11.2026
  angelegt.)
- [x] 2. Export-Voreinstellungen fuer Browser und Windows anlegen und einen
  ersten Test-Export im Browser pruefen (frueh, damit Probleme mit
  4.8-dev6 im Web sofort auffallen).
- [x] 3. Testszene mit Boden (Platzhalter-Tiles) und Kamera.
- [x] 4. Professor als Platzhalter: Laufen und Springen (variable
  Sprunghoehe, Coyote Time, Sprungpuffer; Werte in einer Datendatei).
- [x] 5. Zeitblase, Grundsystem: sichtbare Blase um den Professor, drei
  Zeitstufen, Objekte in der Blase laufen langsamer oder schneller und
  werden markiert. Testobjekt: fliegende Plattform.
- [x] 5a. Lichtschranke (eingeschoben am 07.11.2026): Strahl zwischen zwei
  Sendern, Durchlaufen sendet ein Signal an Ziele (Plattform an/aus);
  Schnittstelle Signal-Empfaenger. Dabei: Aufloesung 960 x 540, Plattform
  mit Wartezeit an den Enden.
- [x] 6. Bedienfeld des Time Shifters: Shift halten = Bedienfeld gross in
  der Mitte, Spiel pausiert; Zeitregler per Maus; kleines Symbol fuer die
  Zeitstufe im Spiel.
- [x] 7. Tod und Klonstation: toedliche Objekte, Neustart am Levelanfang.
- [x] 8. F1-Entwicklermenue (1.9): Unverwundbar, Teleport, Level-Auswahl,
  alle Upgrades. (Umgesetzt: Unverwundbar, Teleport, Level-Auswahl, Level
  neu starten, alle Upgrades (Schritt 14). Test-Szenarien und Testmodus
  folgen mit Schritt 16.)

**Meilenstein 2: Spielelemente und Vertical Slice (Ziel 17.11.)**

- [x] 9. Projektil und Projektil-Werfer: toedlich bei seitlicher
  Beruehrung, man kann daraufstehen und mitfliegen.
- [x] 10. Schalter bzw. Trefferflaeche und Tuer (Projektil loest Impuls
  aus).
- [x] 11. Pendel bzw. rotierende Gefahr.
- [x] 12. Timer bzw. Zeitschaltuhr (z. B. Tuer bleibt laenger offen).
- [x] 12a. Toedlicher Laser im Takt (an, aus, Startversatz, Warnstrahl),
  dazu Lichtschranke auf Blau umstellen (eingeschoben am 10.11.2026, 2.4).
- [x] 13. Formregler: Cursor auf dem Oszilloskop (x und y), Radius, dazu
  die Oszilloskop-Anzeige.
- [x] 14. Schrotthaufen und Upgrades: Regler werden schrittweise
  freigeschaltet.
- [x] 15. Level-Builder und Levelfolge: Level-Vorlage (Klonstation,
  Ausgang), alle Elemente als Drag-and-drop-Bausteine, Levelreihenfolge in
  einer Datendatei, Wechsel zum naechsten Level.
- [x] 16. Titelbildschirm (New Game, Continue, Beenden) und Speichern bzw.
  Laden (2.5, 2.7).
- [x] 16a. Bausteine fuer Werkstatt und Tutorial (eingeschoben am
  10.11.2026, 2.9): Interaktionstaste E (`interact`), Fahrstuhl mit
  Sprechblase (geroestete Keycard), Wandhinweis (Taste(n) und Wort per
  Text-ID). Die Sprechblase nutzt das System aus Schritt 18; bis dahin eine
  einfache Fassung.
- [ ] 17. Werkstatt (Tutorial) und erste Level
  bauen (Platzhalter-Grafik). **Die Level baut der Nutzer**, die KI liefert
  die Bausteine und hilft. Danach: kompletter Testdurchlauf = Vertical
  Slice. (KI-Teil erledigt am 13.11.2026: Werkstatt als Wimmelbild,
  Deko-Requisiten, Rueckwand, Platzhalter-Level (heute `level_03`). Offen:
  Pflichtraetsel und echte Level durch den Nutzer.)

**Meilenstein 3: Inhalt und Grafik (Ziel 24.11.)**

- [x] 18. Sprechblasen-System fuer die Sprueche des Professors (Texte
  englisch in Datendatei) inkl. Respawn-Kommentar.
- [x] 19. Grafik: Farbpalette festlegen, Professor-Sprite mit Animationen,
  Tileset und Objekte. (13.11.2026: Palette steht seit
  Schritt 1, Professor-Sprite vom Nutzer; Gelaende-Tiles, Rueckwand, Werfer
  und Projektil neu gezeichnet, siehe 2.9 "Grafik Schritt 19".)
- [x] 19a. Tileset Rohre mit Autotiling, Vorder- und Hintergrund, Dampf
  optional animiert (eingeschoben am 10.11.2026, 2.9). (Umgesetzt am
  13.11.2026 als Platzhalter-Grafik mit Dampfaustritt-Baustein; echte
  Grafik mit Schritt 19.)
- [x] 19b. Zeitblase als Shader: Wobble und chromatische Aberration im
  Bereich der Blase, Tempo je Zeitstufe, Staerke einstellbar (eingeschoben am
  10.11.2026, 2.3).
- [ ] 20. Restliche Level (frueher "der Selbstschussanlage"; Platzhalter
  `level_03` und `level_04` von der KI, 13.11.2026; die echten
  Level baut der Nutzer.)
- [x] 21. Elektromagnet, blaue Rueckwand, Platzhalter `level_05` (frueher
  "Teslakammer"; seit 13.11.2026 keine Bereiche mehr, echte Level baut der
  Nutzer).
- [x] 21a. Lineare Levelstruktur `level_01` ... und Sandbox statt Bereichen
  und Testlevel (13.11.2026, Wunsch des Nutzers).
- [x] 22. Intro-Sequenz: Comic zum Durchklicken ohne Text, vier Szenen,
  Panels mit kleinen Animationsschleifen (3.5).
- [x] 23. Ende und Abspann: Keycard funktioniert doch, Fahrstuhlfahrt nach
  unten mit Pizza, Credits waehrend der Fahrt (3.5).

**Meilenstein 4: Ton, Feinschliff, Abgabe (Ziel 28.11., Puffer bis 01.12.)**

- [x] 24. Soundeffekte (1.7, `tools/make_sfx.py`, Autoload `Sfx`) und
  Musik (sechs Songs, `tools/make_music.py`, v0.62).
- [ ] 25. Feinschliff: Spielgefuehl (erledigt, 2.2), Effekte, Parallax
  (erledigt), Schwierigkeitskurve, Lektorat der Texte.
- [ ] 26. Release: Exporte fuer Browser und Windows, Checklisten 6.1 bis 6.4,
  itch.io-Seite, Abgabe auf der Jam-Seite.

### 4.5 Ausbaustufe: [Name]

- [ ] [n]. [...]

---

## Kapitel 5: Aktueller Stand und Versionsprotokoll

### 5.1 Aktueller Stand

> **Ausfuellhinweis:** Dieser Abschnitt wird bei jedem Schritt
> **ueberschrieben**, nicht ergaenzt. Hoechstens etwa 20 Zeilen, keine
> Historie und keine Technikdetails (die stehen in den Kapiteln 1 bis 3,
> im Versionsprotokoll und in Git).

**Stand vom 29.11.2026, Version v1.0 (Abgabestand)**

- **Phase:** fertig, Abgabe fuer Game Off 2026 (Abgabeschluss 01.12.2026,
  22:37). Der Nutzer betrachtet das Spiel als fertig.
- **Zuletzt erledigt (v1.0):** alle offenen Arbeiten committet (neue
  Comic-Panels, Musik, Comic-Sounds, Bedienfeld-Gehaeuse, letzte
  Levelaenderungen), Deko fuer Level 9 (Chemie) und 10 (Elektro), README
  mit Steuerung, Credits und KI-Angaben (Claude Code, Retro Diffusion),
  Credits im Spiel ergaenzt, Tag `v1.0`.
- **Spielbar:** Titel -> Intro -> Level 1 (Werkstatt) bis Level 10 ->
  Ende. Sandbox ueber F1.
- **Naechster Schritt (Nutzer):** itch.io-Seite mit Web-Build
  (`build/web`) und Windows-Build (`build/windows`) hochladen, beim Jam
  einreichen und im Formular die KI-Nutzung angeben (siehe README).
- **Bekannte Probleme:** Level 2 ist ohne Time Shifter nur in wenigen
  kurzen Zeitfenstern schaffbar (bewusst so, Entscheidung des Nutzers).

### 5.2 Versionsprotokoll

Das Versionsprotokoll steht in einer eigenen Datei: **`versionsprotokoll.md`**
(im Projektordner, neben dieser Dokumentation). Nach jedem Schritt kommt dort
ein neuer Eintrag oben dazu; bestehende Eintraege werden nie ueberschrieben.

---

## Kapitel 6: Veroeffentlichung

> **Ausfuellhinweis:** Spaetestens zum Vertical Slice anlegen; die Punkte
> sind eine Checkliste und werden abgehakt.

### 6.1 Export

| Voreinstellung | Ziel | Besonderheiten |
| --- | --- | --- |
| Windows | `build/windows/time_shifter.exe` | 64 Bit, Spieldaten (PCK) in die Exe eingebettet; Icon [offen] |
| Web | `build/web/index.html` | ohne Thread-Support (laeuft auf itch.io ohne Sonderkonfiguration), Canvas passt sich dem Fenster an |

Export per Kommandozeile (die KI nutzt die Konsolenfassung von Godot):
`--headless --path . --export-release "Web" build/web/index.html` bzw.
`"Windows" build/windows/time_shifter.exe`. Lokaler Browser-Test:
`python -m http.server 8060 --bind 127.0.0.1 --directory build/web`, dann
http://localhost:8060 oeffnen.

Startbildschirm (Boot Splash): ohne Godot-Logo, Hintergrund `#2e222f` aus
der Palette.

- [x] Export-Vorlagen genau zur Editor-Version installiert (4.8-dev6).
- [ ] "Mit Debug exportieren" aus (sonst sind die Entwickler-Werkzeuge
  aktiv). Hinweis: Die KI exportiert mit `--export-release`.
- [ ] Spielsymbol (Icon) fuer Fenster, Exe und Browser-Tab.
- [x] Ordner `build/` von Engine und Git ausgenommen (`build/.gdignore`,
  `.gitignore`).

### 6.2 Plattform-Abweichungen

Ein Projekt fuer alle Exporte; das Spiel erkennt die Plattform selbst und
weicht nur dort ab.

> **Ausfuellhinweis:** Erfahrungen aus dem Browser-Export (Godot): Ein
> Browserspiel kann sich nicht selbst beenden (Beenden-Knopf ausblenden);
> Vollbild nur nach einer Eingabe des Spielers; ohne Threads spielt der
> Browser Toene im "Sample"-Modus ab, der keine zur Laufzeit angelegten
> Kanaele, geschichtete Musik oder Tonhoehenaenderung kann (dann
> Wiedergabe-Typ "Stream" fuer Web einstellen); gespeichert wird zusaetzlich
> beim Verlassen des Tabs, weil es kein Schliessen-Signal gibt. Touch:
> eigene Bedienelemente, nur aktiv auf Handy/Tablet, Tastenhinweise als
> Symbole.

- [Plattform]: [Abweichung]

### 6.3 Vor dem Release

- [ ] Lektorat aller Texte (siehe Regel 13: erst Funde melden, dann
  aendern).
- [ ] Kompletter Durchlauf von Anfang bis Ende ohne Entwickler-Werkzeuge.
- [ ] Erklaerungen fuer neue Spieler (Steuerung, nicht selbsterklaerende
  Mechaniken) von jemand Fremdem testen lassen.
- [ ] Erster Start ohne vorhandenen Spielstand geprueft.
- [ ] [Uebersetzung vollstaendig]
- [ ] Repo und Dateien auf persoenliche Daten geprueft (siehe 1.12).
- [ ] `README.md` aktuell: Credits und Lizenzen aller fremden Assets,
  KI-Hinweis, Link zur itch.io-Seite.
- [ ] Letzter Stand vor dem Abgabeschluss (01.12.2026, 22:37) gepusht.
- [ ] Spiel auf der Jam-Seite eingereicht, Link zum Repo angegeben, Frage zur
  KI-Nutzung wahrheitsgemaess beantwortet.

### 6.4 Store-Seite ([Plattform, z. B. itch.io])

Unterlagen im Ordner `[itch/]` (von der Engine ausgenommen), Texte in
`[itch/store_page.md]`.

- [ ] Cover-Bild ([Groesse, z. B. 630 x 500 px])
- [ ] Kurzbeschreibung / Tagline
- [ ] Beschreibung (ohne Spoiler, siehe 3.6)
- [ ] Tags
- [ ] Screenshots
- [ ] Banner, Seitenhintergrund, Hintergrund fuer das eingebettete Spiel
- [ ] Hinweis zu Download und Installation
- [ ] Einstellungen fuer das eingebettete Spiel (Groesse, Vollbild-Knopf,
  "Mobile friendly", Ausrichtung)
