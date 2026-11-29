# Versionsprotokoll: Time Shifter

Gehoert zur Projektdokumentation (`projektdokumentation.md`, Kapitel 5).
Neue Eintraege werden fortlaufend oben ergaenzt, bestehende nie ueberschrieben.

> **Regeln fuer dieses Protokoll (Block nach dem Ausfuellen behalten oder
> in die Projektdoku, Regel 8, uebernehmen)**
>
> **Wann ein Eintrag entsteht:** nach jedem abgeschlossenen Schritt, nach
> jeder Runde Nachbesserungen und bei jeder Festlegung, die die Doku aendert
> (auch ohne Code, z. B. neue Regel, eingepflegte Notizen, geaenderte
> Handlung). Ein Eintrag pro Commit bzw. pro Runde, nicht pro Datei.
>
> **Format:**
>
> ```
> **vX.Y - JJJJ-MM-TT: Titel**
>
> - Aenderung 1
> - Aenderung 2
> ```
>
> **Versionsnummern:**
>
> - `v0.1` ist der Projektstart; jeder Eintrag zaehlt die zweite Zahl um
>   eins hoch (`v0.9`, `v0.10`, `v0.11` ...). Die zweite Zahl ist ein
>   Zaehler, kein Dezimalbruch: Auf `v0.99` folgt `v0.100`.
> - `v1.0` ist die erste veroeffentlichte Fassung (Release). Danach geht es
>   mit `v1.1`, `v1.2` ... weiter.
> - Ein grosser Umbruch nach dem Release (z. B. neue Plattform, grosse
>   Erweiterung) darf `v2.0` werden.
>
> **Titel:** sagt, was sich fuer den Spieler bzw. das Projekt geaendert hat,
> nicht welche Dateien. Bei Schritten der Aufgabenliste die Nummer davor:
> "Schritt 12 - Schalter und Tuer", bei Bloecken "Titel (Schritte 12-16)".
> Sonst z. B. "Nachbesserungen", "Feinschliff Level 3", "Festlegung:
> Handlung des zweiten Akts".
>
> **Punkte:**
>
> - Zwei bis sechs Punkte, je ein bis drei Zeilen.
> - Aus Sicht des Spielers bzw. Nutzers formulieren ("Die Tuer oeffnet sich
>   erst nach dem Schalter"), nicht als Code-Beschreibung. Dateinamen oder Werte
>   nur, wenn man sie spaeter wiederfinden muss (neue Datendatei, neues
>   Werkzeug, neue Taste).
> - Geaenderte Regeln und Arbeitsweisen ausdruecklich nennen ("Regel 8
>   geaendert: ...").
> - Entscheidungen des Nutzers festhalten, wenn sie eine fruehere Fassung
>   ersetzen ("Gegner prallen am Schild ab (vorher liefen sie hindurch)").
> - Optional am Ende: "Geprueft: ..." (was die KI selbst getestet hat).
> - Was technisch im Detail passiert ist, steht in Git; was jetzt gilt, steht
>   in der Projektdokumentation. Das Protokoll wiederholt beides nicht.

**v1.0 - 2026-11-29: Abgabestand**

- Der Nutzer erklaert das Spiel fuer fertig. Alle bis dahin offenen Arbeiten committet (neue Comic-Panels mit Retro Diffusion, Musik inkl. Song 9, Comic-Sounds, Bedienfeld-Gehaeuse, Aenderungen an Level 8 und 9).
- Deko fuer Level 9 (Chemie) und Level 10 (Elektro).
- README: Steuerung, vollstaendige Credits und KI-Angaben (Claude Code fuer Code, Musik, Sounds und Teile der Grafik; Retro Diffusion fuer Comic-Panels und Bedienfeld-Gehaeuse). Credits im Spiel ergaenzt.
- Alle Tests, Palettenpruefung und Exporte (Web, Windows) geprueft; Git-Tag `v1.0`.

**v0.90 - 2026-11-29: Tuer in Level 10 verschwindet oben in der Wand**

- Die Tuer in Level 10 faehrt beim Oeffnen ueber beide Raketenbahnen in ein neues Wandstueck und blockiert keine Rakete mehr.
- Geprueft: `test_level10` (11), Bildaufnahme der offenen Tuer.

**v0.89 - 2026-11-29: Gedrehte Tuer in Level 9, Laser-Raetsel in Level 10**

- Tueren oeffnen in ihre gedrehte Richtung; die Tuer in Level 9 liegt waagrecht und gleitet nach rechts auf.
- Level 10: Der Laser brennt dauerhaft und geht nur fuer 10 s aus, wenn beide Raketen gleichzeitig die Trefferflaechen treffen.
- Geprueft: `test_level09` (9), neuer Test `test_level10` (8), Bildaufnahmen von Level 9 und 10.

**v0.88 - 2026-11-29: Einschlag-Effekt der Raketen**

- Trifft eine Rakete etwas, spruehen kleine Funken und Rauch von der Trefferstelle weg.
- Geprueft: neuer Test `test_rocket_impact` (4), Raketen-Tests gruen, Bildaufnahme des Einschlags.

**v0.87 - 2026-11-29: Lichtschranke in Level 10**

- Level 10: Die Lichtschranke oeffnet die Tuer (bleibt offen); Level 10 bringt beim Direktstart alle Upgrades mit. Level 10 steht in der Reihenfolge. Test fuer Level 9 und 10.

**v0.87 - 2026-11-29: Sprechblasen leicht durchscheinend**

- Die weisse Flaeche der Sprechblasen scheint leicht durch (Deckkraft 0,75, `bubble_fill_alpha` in `data/speech_settings.tres`) und verdeckt weniger vom Level; Rand, Spitze und Text bleiben deckend.
- Regel 1.7 ergaenzt: neue Ausnahme fuer die Sprechblasen-Flaeche (Wunsch des Nutzers), wie bei der Zeitblase.
- Geprueft: test_speech (neue Pruefung der Deckkraft, Groesse unveraendert), Bildaufnahme im Level.

**v0.86 - 2026-11-29: Raketen nur vorn toedlich, Hinweise im Bedienfeld, Lichtschranke in Level 9**

- Waagrechte Raketen sind nur noch an der Spitze toedlich, nicht mehr am Heck.
- Nach jedem Upgrade zeigt das Bedienfeld einen Hinweis auf das neue Steuerelement, bis man es das erste Mal benutzt.
- Level 9: Die Lichtschranke oeffnet die Tuer.
- Neue Tests `test_rocket_hitbox`, `test_upgrade_tips`, `test_level09`; alle Tests und Exporte geprueft.

**v0.85 - 2026-11-29: Fahrstuhl schaukelt fluessig wie im Auto**

- Im Abspann bewegt sich nur noch das Bild im Fahrstuhl-Panel, der Comic-Rahmen bleibt stehen (Rahmen als eigenes Bild `ending_e4_frame.png`).
- Statt einzelner Ruckler schaukelt die Kabine gleichmaessig und fluessig (zwei ueberlagerte Schwingungen, hoechstens ein halber Bildpixel), auch um Bruchteile eines Pixels; neuer Shader `pixel_shift.gdshader` haelt die Kanten scharf.
- Geprueft: test_ending (Bereich, fluessige Schritte, fester Rahmen), Bildaufnahme bei 0, 0,25 und 0,5 px Versatz.

**v0.84 - 2026-11-29: Feinschliff nach Review (Titel, Etagenanzeige, Steuerung)**

- Titelbildschirm mit dem Comic-Bild "Schweissen" als Buehne, Schriftzug darauf, Knoepfe darunter nebeneinander.
- Zeitstufe auch per waagrechtem Mausrad (Browser melden Shift + Rad oft so) und mit W/S bzw. Pfeil hoch/runter bei gehaltener Shift-Taste; Wandhinweise in Level 3 und 5 nennen S bzw. W.
- Etagenanzeige beim Levelwechsel: "FLOOR B6", "Pizza: 6 floors up" und die Klone des geschafften Levels; Klone je Level im Spielstand (`level_clone`).
- Leuchtschild "EXIT" ueber dem Ausgang.
- Sprueche frueher und haeufiger; der Respawn-Spruch kommt sofort und bleibt beim Losrennen 1,6 s stehen.
- Level 3 und 4 ohne Deko-Warnstreifen auf der Rueckwand (Schalter `back_wall_stripes`), damit der Starkstrom-Boden klar als Gefahr erkennbar ist.
- Intro-Untertext 1: "Deep down in his lab" statt "Deep below his lab".
- Geprueft: neuer Test `test_polish` (21), `test_upgrades` angepasst, alle uebrigen Tests gruen bis auf `test_time_affect` (scheitert an der noch nicht committeten Raketen-Aenderung einer anderen Sitzung); Bildaufnahmen von Titel, Etagenanzeige und Level 3.

**v0.82 - 2026-11-27: Kleinste Zeitblase etwas groesser**

- Kleinster Radius 40 statt 32 px: Steht der Professor auf einer Rakete, wird sie immer verlangsamt, auch ganz vorn an der Spitze (mit 33 bis 34 px nur in der Mitte). Neuer Test `test_ride_bubble`.
- Testlauf: Hat sich der echte Spielstand waehrend der Tests nur geaendert (z. B. weil nebenher gespielt wurde), bleibt der neue Stand; der alte liegt als `.vor_tests` daneben. Nur ein geloeschter Spielstand wird wiederhergestellt.

**v0.81 - 2026-11-27: Sechs Level-Themen mit eigener Deko, Radius erst ab Level 9**

- Sechs Themen (Werkstatt, Fabrik, Chemie, Elektro, Magnet, Quanten) wechseln reihum von Level zu Level; Rueckwand, Silhouetten, Geraeusch und Requisiten passen jeweils zusammen.
- 24 neue Deko-Requisiten fuer Fabrik bis Quanten (z. B. Foerderband, Abzug, Transformator, Hufeisenmagnet, Quantenrechner), viele animiert; auch im Baukasten.
- Blasengroesse bis Level 9 auf das Minimum begrenzt; der Schrotthaufen "Radius" am Anfang von Level 9 schaltet die volle Groesse frei.
- Schild "SHIFT + WHEEL DOWN" in Level 3 nicht mehr von der Klonstation verdeckt. Alle Tests, Palette und Exporte geprueft.

**v0.80 - 2026-11-27: Kein Ruckeln, Kamera staerker auf dem Professor**

- Hintergrund ruckelte, wenn die Kamera an ihrer Grenze stand (z. B. beim Laufen gegen einen Magneten am Levelrand): Die Ebenen sprangen beim Runden um 1 px. Behoben.
- Kamera-Spielraum 120 statt 80 px (staerker auf den Professor zentriert), Randwaende entsprechend dicker. Test `test_parallax` erweitert.

**v0.79 - 2026-11-27: Ganzes Level sichtbar, Kamera folgt mit Spielraum**

- Zoom 1,15 zurueckgenommen: Das ganze Level ist wieder immer sichtbar. Die Kamera zoomt leicht heraus und folgt dem Professor in einem schmalen Rand aus massiver Wand; so entsteht der Parallax-Effekt (Option `camera_follow_room`, Werkstatt aus).
- Warnstreifen der Rueckwand unter den Aussenwaenden werden beim Start ersetzt, damit sie nicht ins Bild rutschen.
- Level 8 (Umbau des Nutzers): Uhren wieder links zu links, rechts zu rechts, rechte Uhr 1,6 s versetzt; Deko neu verteilt.

**v0.82 - 2026-11-27: Nachbesserung Fahrstuhl-Wackeln**

- Die Kabine wackelt haeufiger (alle 0,6 bis 1,8 s), dafuer schwaecher (ein halber Bildpixel) und kuerzer.

**v0.81 - 2026-11-27: Fahrstuhl im Abspann: Professor kaut genuesslich**

- Neues Fahrstuhl-Panel aus Retro Diffusion: Biss, dann gut 5 s Kauen in wechselndem Tempo, danach der naechste Biss; ruhiger Hintergrund, klarer Pfeil nach unten.
- Bilddauern kommen aus Aseprite (JSON neben dem Sheet); JSON-Dateien von Intro und Ende stehen jetzt im Export-Filter.
- Die Kabine wackelt in zufaelligen Abstaenden kurz auf und ab (statt gleichmaessig zu ruckeln).
- Geprueft: Palette OK, Tests (test_ending um Bilddauern und Wackeln erweitert), Bildaufnahme.

**v0.80 - 2026-11-27: Schriftzug "TIME SHIFTER 3000" auf dem Bedienfeld**

- Das Gehaeuse des Bedienfelds ist hoeher; oben steht auf einem Messingschild "TIME SHIFTER 3000" ueber die ganze Breite.
- Geprueft: Palette OK, alle Tests gruen, Bildaufnahme mit allen Reglern.

**v0.79 - 2026-11-27: Sound zu jedem Comic-Bild**

- Jedes Bild in Intro und Ende spielt beim Erscheinen einen kurzen Sound passend zum Bild (bis 3 s): Waehlscheibe, Telefonklingel, Schweissen, Zapp, Lieferwagen, Ding-Dong, Nachtgrillen, Kartenleser, Fahrstuhltuer, Lotusfloete mit "Boing". Der erschrockene Professor (Intro 4 links) bleibt auf Wunsch des Nutzers still.
- Geprueft: alle Tests gruen; `test_sfx` prueft, dass jedes Bild (ausser Fahrstuhl und erschrockenem Professor) einen Sound bis 3 s hat.

**v0.78 - 2026-11-27: Leichter Zoom statt Parallax nach der Figur**

- Parallax nach der Figur (v0.75) zurueckgenommen, wieder der urspruengliche Parallax nach der Kamera.
- Leichter Zoom 1,15 in allen Leveln (sichtbar etwa 75 % der Flaeche), damit die Kamera scrollt; die Werkstatt behaelt Zoom 2.

**v0.77 - 2026-11-27: Sprechblasen stoeren nicht mehr**

- Sprueche des Professors kommen nur noch im Stillstand und verschwinden, sobald er laeuft oder springt; der Fahrstuhl-Hinweis bleibt stehen.
- Sprechblasen kleiner und am Bildrand immer ganz sichtbar (vorher teils abgeschnitten). Neuer Test `test_speech`.

**v0.76 - 2026-11-27: Bilduntertexte in Intro und Ende**

- Unter jedem Comic-Panel steht ein kurzer Satz zur Handlung (Dialoge in Anfuehrungszeichen), damit man die Geschichte besser versteht; Texte in `dialogues/comic.json`.
- Neuer Test `test_comic` (jedes Panel mit Text, passt aufs Bild). Alle Tests, Exporte Web und Windows.

**v0.75 - 2026-11-26: Kein Zoom, Parallax folgt der Figur**

- Zoom-Test verworfen: Level wieder mit Zoom 1 (fuellen den Bildschirm), Werkstatt wieder Zoom 2 und ohne Einmauerung.
- Parallax auch ohne scrollende Kamera: Die tiefe Ebene hinter den Wanddurchbruechen wandert mit der Figur mit. Neuer Test `test_parallax`.

**v0.74 - 2026-11-26: Naeher herangezoomt (Test)**

- Kamera in allen Leveln auf Zoom 1,5 (auch Werkstatt, vorher 2): Die Level scrollen, der Parallax-Effekt kommt zur Geltung.
- Raeume kleiner als der Ausschnitt stehen mittig; die Werkstatt ist rundum eingemauert.

**v0.73 - 2026-11-26: Level 7 mit drei Uhren**

- Level 7 (Umbau des Nutzers): drei Uhren, drei Werfer, drei Trefferflaechen; jede Uhr gehoert optisch zum Werfer an derselben Stelle (links, Mitte, rechts). Der Gleichzeitig-Schalter wartet auf alle drei. Level 8: Uhren nicht mehr ueber Kreuz verdrahtet.
- Deko in Level 7 neu verteilt, senkrechte hintere Rohre mit Abstand zu Spielelementen.
- `test_level07` prueft beliebig viele Uhren und die Zuordnung links/rechts.

**v0.72 - 2026-11-26: Bedienfeld im Editor ausgeblendet**

- Das Bedienfeld des Time Shifters ist in der Level-Vorlage (und der Sandbox) ausgeblendet, damit es im Editor nicht die Sicht versperrt; im Spiel oeffnet Shift es wie bisher (neu in `test_upgrades` geprueft).

**v0.72 - 2026-11-26: Einheitliche Lo-Fi-Musik, Musik im End-Comic, weichere Schritte**

- Songs 1 bis 5 neu: alle im gleichen Vibe wie Song 7 und 8 (Tueftelspiel, entspannt, ein Hauch Lo-Fi, raetselhaft), 78 bis 90 BPM, Jazz-Akkorde, Vinyl; Melodien und Erkennungszeichen bleiben (Uhr-Ticken, Marimba, Klonk). Neues Instrument Spieluhr.
- Neuer Song 9 "The Keycard" im End-Comic, blendet beim Fahrstuhl in Song 6 ueber (Song 6 unveraendert). Intro behaelt Song 2 (jetzt ebenfalls Lo-Fi).
- Schritte des Professors etwas weniger metallisch (kuerzerer Ausklang, dumpferer Anschlag).
- Alle Songs gleich laut (`data/music.json` -4 dB); Generator mit eigenem Zufall je Song.
- Geprueft: alle Tests gruen (`test_ending` prueft Song 9, `test_music` prueft, dass Intro und End-Comic hoerbar Musik spielen), Pegel und Klangbalance der neuen Songs gemessen (gleich wie Song 7).

**v0.71 - 2026-11-26: Uhren-Raetsel in Level 7, Level 8, Deko**

- Level 7: zwei gleich schnelle, versetzte Zeitschaltuhren loesen je einen Raketenwerfer aus; die Tuer oeffnet nur, wenn beide Raketen fast gleichzeitig treffen. Mit dem Time Shifter eine Uhr in Gleichtakt bringen.
- Neue Bausteine bzw. Optionen: Gleichzeitig-Schalter, Werfer `fire_on_signal`, Zeitschaltuhr `start_offset`, Trefferflaeche sendet `triggered`.
- Level 8: Kopie von Level 7, am Anfang der Schrotthaufen "Form".
- Level 2 bis 8: abwechslungsreiche Hintergruende (eigenes Thema je Level), Requisiten und hintere Rohre; Gameplay unveraendert, Musik wie vorher. Sprung-Hinweis in Level 2 etwas hoeher (verdeckte die Klonstation).
- Tests: `test_level07` (Level 7 und 8), Level 8 in `test_upgrades`. Alle Tests, Exporte Web und Windows.

**v0.70 - 2026-11-26: Bedienfeld des Time Shifters mit Metallgehaeuse**

- Das Bedienfeld ist jetzt eine gruene Metallplatte mit Kabeln (Bild aus Retro Diffusion, `ui_time_shifter_housing`); Zeitregler, Oszilloskop und Drehknopf sitzen in ihren Fenstern.
- Die Regler zeichnen ohne Gehaeuse nur noch die beweglichen Teile (`draw_frame`); der Zeitregler skaliert mit der Fenstergroesse.
- Geprueft: Palette OK, alle Tests gruen, Bildaufnahmen mit allen Reglern und im gesperrten Zustand.

**v0.69 - 2026-11-26: Abspann wieder im Fahrstuhl**

- Nach der Pointe faehrt der Professor wieder im Fahrstuhl nach unten (altes Panel als e4), daneben die Credits; mit dem "Ding" startet die Fahrstuhlmusik (Song 6), der Comic davor ist ohne Musik.
- Neuer Test `test_ending`; `test_magnet` und `test_upgrades` haengen nicht mehr an den Inhalten von Level 6 bzw. der Zahl der Level.

**v0.68 - 2026-11-26: Ueber Rohrkanten laufen**

- Auf Rohren blieb man an Ecken, T-Stuecken, Kreuzungen und Kappen haengen: deren Kollision war 1 px dicker als die der geraden Stuecke. Jetzt ueberall 10 px, man laeuft ohne Springen drueber.
- Neuer Test `test_pipes` (vorher haengen geblieben, jetzt durch). Alle Tests, Exporte Web und Windows.

**v0.67 - 2026-11-26: Neue Comic-Panels fuer Intro und Ende**

- Alle elf Panels neu, erzeugt vom Nutzer mit Retro Diffusion; als Standbilder (Animationen verworfen, Entscheidung des Nutzers).
- Fremde Farben fast unsichtbar auf Resurrect 64 gebracht; schmaler Pinselrahmen und Pizza-Sprechblase in Szene 1 als eigene Aseprite-Ebenen.
- Originale und Referenzbilder in `graphics/source/comic/` (mit `.gdignore`); `check_palette.gd` ueberspringt solche Ordner.
- Geprueft: Palette OK, alle Tests gruen, Bildaufnahmen von Intro und Ende.

**v0.66 - 2026-11-26: Elektromagnet anziehen oder wegdruecken**

- Parameter `mode` (Attract/Repel) mit Erklaerung im Inspector; `lift_speed` und `lift_accel` nur noch positiv, die Richtung kommt allein aus `mode`.
- Neuer Test `test_magnet`: Boden-Magnet stoesst ab bzw. haelt fest. Alle Tests gruen.

**v0.65 - 2026-11-26: Level umgebaut, Time Shifter schrittweise freigeschaltet**

- Werkstatt (Level 1) halb so hoch und 60 % so breit (36 x 17 Tiles), Kamera-Zoom 2, ohne Hindernis, Sprung-Hinweis und sichtbare Klonstation (neu: `station_visible`).
- Level 2: nur der Sprung-Hinweis; Werfer mit zufaelligem Takt (2-4 s) und erstem Schuss (1-2 s); Time Shifter hier noch gesperrt.
- Neue Upgrades: `upgrade_time_shifter` (Bedienfeld und langsam, Schrotthaufen am Anfang von Level 3, Hinweis SHIFT + WHEEL DOWN) und `upgrade_fast` (Schrotthaufen am Anfang von Level 5, Hinweis SHIFT + WHEEL UP). Gesperrte Stufe auf dem Zeitregler mit Abdeckplatte; Zeitanzeige erst mit Time Shifter. Level-Option `required_upgrades`.
- Alte Level 5 und 6 geloescht, 7 und 8 heissen jetzt 5 und 6. Level 5: Laser dauerhaft an, Lichtschranke schaltet ihn fuer 3 s ab, Countdown bei jedem Durchgang neu (neu: `reactivate_after`).
- Wandhinweis kennt "+" zwischen Tasten; Upgrade-Einblendungen warten aufeinander.
- Tests: neu `test_upgrades`, `test_level05`; Testlauf mit `--fixed-fps 60` (schneller als Echtzeit). Alle Tests, Exporte Web und Windows.

**v0.64 - 2026-11-23: Zwei Lo-Fi-Songs**

- Song 7 "Coffee Break Circuits" (C-Dur, 80 BPM) und Song 8 "Late Night Lab" (Es-Dur, 72 BPM): entspannter Lo-Fi mit E-Piano-Akkorden (Septimen, Nonen), weichem Boom-Bap, gedaempften Hoehen, Band-Leiern und Vinyl-Knistern; nahtlose Schleifen.
- Im Inspector des Levels waehlbar ("music" 7 bzw. 8); Auto-Musik fuer die Themen Chemie (7) und Magnet (8), vorher 4 und 5.
- Geprueft: Pegel und Schleifenuebergaenge gemessen, alle Tests, Exporte Web und Windows.

**v0.63 - 2026-11-22: Raketenregen als Level 2, pixelgenaue Zeitblase, Zeit-Schalter**

- Level des Nutzers (frueher `level_06`, Raketenregen) ist jetzt Level 2 direkt nach der Werkstatt (Tausch mit dem alten `level_02`, das jetzt `level_06` ist). Die Shift- und Mausrad-Hinweise sind aus der Werkstatt hierher gewandert. Werfer-Takt 4,2 s (vorher 4 s): ohne Zeitblase unmoeglich, mit langsamer Zeit schaffbar (per Simulation geprueft).
- Werfer sind drehbar und schiessen in ihre Richtung (von der Decke nach unten); vorher stuerzte Level 6 beim ersten Schuss ab (Werfer unter einem einfachen Node) und Raketen flogen trotz Drehung seitlich. Senkrechte Raketen sind rundum toedlich und etwas groesser als ihr Koerper: kein Ueberleben mehr zwischen zwei Raketen.
- Zeitblase wirkt pixelgenau: erst wenn sie die sichtbaren Pixel eines Objekts beruehrt (vorher ein ungedrehtes Rechteck).
- Jeder Zeit-Baustein hat im Inspector den Schalter `time_shifter` (Gruppe "Time Shifter"); beim Werfer getrennt fuer Werfer und Raketen (`projectile_time_shifter`).
- Geprueft: neue Tests `test_level02` und `test_time_affect`, alle Tests, Exporte Web und Windows.

**v0.62 - 2026-11-22: Musik**

- Sechs Songs mit fester ID: 1 Time Shifter (Titel), 2 Pizza on the Line (Intro), 3 Tinkering (Werkstatt), 4 Clockwork Lab (Fabrik/Chemie), 5 Quantum Climb (Elektro/Magnet/Quanten), 6 Going Down (Ende, Fahrstuhl-Bossa). Nahtlose OGG-Schleifen, erzeugt mit `tools/make_music.py` (laeuft in Blender).
- Level waehlen ihren Song im Inspector ("music", Auto = nach Hintergrund-Thema); gleicher Song laeuft beim Levelwechsel weiter, sonst Ueberblendung.
- Musik klingt gedaempft, solange Spielmenue oder Time-Shifter-Bedienfeld offen sind. Credits nennen Musik und Sound.
- Automatische Tests liegen jetzt im Repo (`tests/`, Runner `tools/run_tests.sh`, vom Export ausgeschlossen); die alten Tests im temporaeren KI-Ordner waren verloren gegangen, dabei wurde der echte Spielstand geloescht. Der Runner sichert Spielstand und Einstellungen und stellt sie bei Aenderung wieder her.
- Geprueft: Tests Musik, Spielmenue, Sounds, Spielgefuehl; Exporte Web und Windows; Pegel und Schleifenuebergaenge gemessen.

**v0.61 - 2026-11-14: Spielmenue, Metall-Schritte, ruhigere Landung**

- Spielmenue mit Esc: Continue (oder Esc), Settings mit Lautstaerke (gesamt, Effekte, Umgebung, Musik; gespeichert in `user://settings.cfg`), Quit mit Nachfrage zum ungespeicherten Fortschritt, dann Titelbildschirm.
- Schritte klingen nach hohlem Metallrohr und kommen genau beim Aufsetzen des Fusses (Run-Bild 8 und 12 in Aseprite); Menue-Klick klingt wie eine mechanische Tastatur.
- Landung halb so stark (Stauchung, Wackeln), mehr Staub bei Sprung, Landung und Richtungswechsel.
- Zeitblase auf Normaltempo ganz unsichtbar (vorher schwacher Rand und Shader); Kamera-Vorausblick und Zoom-Impuls entfernt (Entscheidung des Nutzers).
- Geprueft: alle automatischen Tests (neu: Spielmenue), Exporte Web und Windows.

**v0.60 - 2026-11-14: Soundeffekte, Spielgefuehl, handgezeichnete Comics**

- Soundeffekte fuer Schritte, Sprung, Landung, Tod, Klonstation, Ausgang, Time-Shifter-Bedienfeld, Zeitstufen, alle Bausteine, Schrott, Upgrade, Sprechblasen, Menue und Comic; Dauertoene laufen mit der Zeitblase. Ambient je Hintergrund-Thema. Erzeugt mit `tools/make_sfx.py`, Tabelle `data/sfx.json`, Busse SFX/Ambient/Music. Noch keine Musik (macht der Nutzer).
- Spielgefuehl (Schritt 25): Strecken beim Absprung, Stauchen beim Landen, harte Landung bremst und laesst den Boden beben, Staub, Hitstop bei Tod und Einsammeln, Kamera schaut voraus, Zoom-Impuls beim Stufenwechsel. Werte in `data/game_feel.tres`.
- Intro- und End-Comic wie handgezeichnet: Pinselrahmen, Schraffur, Papierkorn, Tusche-Kontur.
- Geprueft: alle automatischen Tests (neu: Sounds, Spielgefuehl), Exporte Web und Windows.

**v0.59 - 2026-11-14: Parallax-Hintergrund**

- Tiefe Ebene mit Kabeln und Maschinen (blinkende LEDs), Rueckwand mit Oeffnungen (fehlende Paneele), Parallax: tiefe Ebene 0,55, Wand und Silhouetten 0,8, hintere Rohre 0,9; Rueckwaende mit Rand neu gefuellt.

**v0.58 - 2026-11-14: Sandbox mit allen Bausteinen**

- Zweiter Raum in der Sandbox: Magnete (Decke, Boden-Trampolin, Wand), Boden-/Wand-/Block-Bausteine, Stege, Rohre vorn und hinten mit Dampf, Fahrstuhl, Ausgang, Deko; eigene Tiles des Nutzers bleiben erhalten. Test prueft, dass jeder Baustein vorkommt.

**v0.57 - 2026-11-14: Hintergrund-Themen mit Silhouetten**

- Sechs Themen (Werkstatt, Fabrik, Chemie, Elektro, Magnet, Quanten) je Level an der Wurzel waehlbar: Wandfarbe und 54 dezente Silhouetten, zufaellig mit Startwert und Dichte verteilt, im Editor sichtbar.
- Wand-Tileset mit 6 Farbvarianten; Rueckwand fuellen nimmt die Themenfarbe.

**v0.56 - 2026-11-14: 17 neue Deko-Requisiten**

- Requisiten-Atlas auf 35 Typen erweitert (teils animiert), Baukasten-Eintraege, 18 weitere Requisiten in Level 1.

**v0.55 - 2026-11-14: Blasen-Shader auffaelliger, Seifenblasen-Rand**

- Langsam: Woelbung, traege Ringwellen, kuehler Schimmer; schnell: Zeilenzittern, Unschaerfe nach aussen, starke Farbtrennung; Rand: Zug zur Randlinie und schillernder Film; farbiger Kreis entfaellt.

**v0.54 - 2026-11-14: Elektromagnet: Anziehen/Abstossen, Drehung, Breite**

- Modus Anziehen oder Abstossen (Feldlinien fliessen passend), Feldrichtung folgt der Drehung, `field_width` verbreitert Sprite, Kollision und Feld; Kraft beim Professor in beliebiger Richtung (`apply_magnet_force`).

**v0.53 - 2026-11-14: Rohre verbinden sich beim Malen**

- Rohr-Ebenen mit eigenem Skript: beliebiges Rohr-Tile malen, Form und Variante werden automatisch gesetzt (auch beim Loeschen).

**v0.52 - 2026-11-14: Aseprite-Quellen fuer Intro und Ende**

- Elf Panels als .aseprite mit Ebenen (Hintergrund, Figuren, Effekte) und Frames in `graphics/source/comic/`, im Aseprite-Sync als Eintraege nur mit Sheet; Intro und Ende lesen die Bilderzahl aus dem Sheet.

**v0.51 - 2026-11-13: Lineare Level, Sandbox**

- Bereiche gestrichen: Level heissen `level_01` (Werkstatt) bis `level_05`; `level_sentry_01` des Nutzers ist jetzt `level_02`.
- Testlevel heisst `sandbox` (Spielwiese des Nutzers); eingefrorene Testszenen fuer die automatischen Tests in `scenes/test/fixtures/` (nicht im F1-Menue); Beispiel-Level dorthin verschoben.
- Szenarien `level_03`, `level_04`, `level_05`, `sandbox_all_upgrades`; Baukasten schlaegt `level_NN` vor; Level-Vorlage nicht mehr in der F1-Levelauswahl; Rueckwand-Variante "Elektro" statt "Tesla".

**v0.50 - 2026-11-13: Schritt 23: Ende und Abspann**

- Comic: Pizza-Uebergabe, Keycard funktioniert doch (gruen), Kinnlade; Fahrstuhlfahrt nach unten mit Pizza und laufenden Credits (`dialogues/credits.json`), THE END mit Klon-Zahl, Taste zum Titel, Esc springt ans Ende.
- Vorlaeufiger Endbildschirm entfernt; Marke `story_finished`.

**v0.49 - 2026-11-13: Schritt 22: Intro-Comic**

- Vier Szenen ohne Text, sieben animierte Panels (Platzhalter-Pixelart), Klick fuer Klick, Esc ueberspringt; erscheint nach New Game, danach das erste Level.

**v0.48 - 2026-11-13: Schritt 21: Teslakammer, Elektromagnet**

- Elektromagnet (`magnet`): Takt, Warnflackern, zieht den Professor nach oben, Schweben, Signal-Empfaenger, Zeitblase; im Baukasten.
- Tesla-Rueckwand (blau, Kupferspulen), Baukasten-Knopf "Rueckwand Tesla".
- Platzhalter `level_tesla_01` (Laser, Magnetlift, Schrotthaufen Form), Szenario `tesla_01`, Durchlauf-Test.

**v0.47 - 2026-11-13: Schritt 20: Platzhalter Selbstschussanlage 3**

- `level_sentry_03`: Raketen-Fahrt ueber eine Starkstrom-Grube, Schrotthaufen "Radius"; Szenarien `sentry_02`, `sentry_03`; automatischer Durchlauf-Test.

**v0.46 - 2026-11-13: Schritt 19b: Zeitblase als Shader**

- Linse in der Form der Blase: Wobble und chromatische Aberration, Tempo je Zeitstufe, Staerken einstellbar; farbige Flaeche entfaellt, Rand bleibt.

**v0.45 - 2026-11-13: Schritt 19: Grafik der Selbstschussanlage**

- Gelaende-Tiles, Werfer (Geschuetzturm) und Projektil (Rakete) neu gezeichnet.
- Rueckwand in der Level-Vorlage vorbefuellt; Baukasten-Knopf "Rueckwand fuellen" (`BackWall.fill`).

**v0.44 - 2026-11-13: Schritt 18: Sprechblasen-System**

- Zufaellige Sprueche des Professors und Respawn-Spruch mit Klon-Nummer (zaehlt im Spielstand mit); Texte in `dialogues/speech.json`, Einstellungen in `data/speech_settings.tres`.

**v0.43 - 2026-11-13: Schritt 17: Werkstatt als Wimmelbild, Deko, Platzhalter-Level**

- 18 Deko-Requisiten (Atlas `deco_workshop`, teils animiert, Zeitblase) als Bausteine in der Baukasten-Gruppe "Deko".
- Rueckwand-Tileset (Paneele, Gitter, Warnstreifen, Kabelkanal), Ebene `BackWall` in der Vorlage.
- Werkstatt dicht bestueckt (ca. 70 Requisiten, Hintergrundrohre mit Dampf); Wandhinweise mit hellem Schild.
- Platzhalter-Level `level_sentry_02` (Starkstrom-Luecke, Werfer), in der Reihenfolge nach `level_sentry_01`.

**v0.42 - 2026-11-13: Rohre, Wand- und Bodenelemente im Baukasten, Streckenanzeige der Plattform**

- Tileset Rohre (`tileset_pipes`) mit Autotiling, vorn mit Kollision, hinten als Deko; Ebenen `PipesFront`/`PipesBack` in der Level-Vorlage (Schritt 19a, Platzhalter-Grafik).
- Baustein Dampfaustritt (`steam_vent`), Takt laeuft mit der Zeitblase.
- Wand- und Bodenelemente (`terrain_block`: Boden, Wand, Block, Steg) mit Groesse in Tiles.
- Baukasten: Mal-Knoepfe fuer Boden, Rohre vorn und hinten; neue Gruppen; Einrasten auf 16 px.
- Fliegende Plattform zeigt im Editor Strecke, Wendepunkt und Startposition.

**v0.41 - 2026-11-13: Baukasten-Leiste im Editor**

- Editor-Plugin `addons/building_blocks/`: Reiter "Baukasten" rechts neben dem Inspector mit allen Bausteinen (Vorschaubild, Tooltip, Ziehen oder Doppelklick), "Neues Level anlegen" (geerbte Szene, Eintrag in die Reihenfolge) und "Testlauf starten" (Testmodus, wahlweise alle Upgrades).
- Bausteine-Liste in `data/building_blocks.json`; Schnellstart ueber `user://dev_quickstart.json` im Entwickler-Menue.

**v0.40 - 2026-11-13: Schritt 17 begonnen: Grundgerueste der Level**

- `level_workshop` (Tutorial-Hinweise in Reihenfolge, Fahrstuhl, Sprungblock, Platz fuer das Pflichtraetsel) und leeres `level_sentry_01`; Levelreihenfolge jetzt Werkstatt -> Selbstschussanlage 1, Beispiel-Level nur noch fuer Tests.
- Szenario `new_game` startet in der Werkstatt.
- Titelbildschirm: 0,3 s Eingabesperre nach dem Erscheinen (verhindert versehentliches New Game).

**v0.39 - 2026-11-13: Schritt 16a: Bausteine fuer Werkstatt und Tutorial**

- Eingabe-Aktion `interact` (E), Grundbaustein `Interactable` mit schwebender E-Tastenkappe.
- Fahrstuhl (`elevator`): Keycard-Leser blinkt rot, E = Sprechblase "Keycard geroestet" (Text in `dialogues/speech.json`, Wortlaut als Vorschlag).
- Einfache Sprechblase (`SpeechBubble`) bis Schritt 18; Textlader `GameTexts`.
- Wandhinweis (`wall_hint`): aufgemalte Tasten und Wort aus `dialogues/hints.json`, Wandfarbe aus der Palette.
- Beispiel-Level 1 mit Fahrstuhl und drei Wandhinweisen.

**v0.38 - 2026-11-13: Schritt 16: Titelbildschirm, Speichern und Laden**

- Titelbildschirm als Hauptszene: New Game (Sicherheitsabfrage bei vorhandenem Spielstand), Continue (ausgegraut ohne Spielstand), Quit (im Browser ausgeblendet); Texte in `dialogues/menu.json`.
- Globales System `SaveGame`: JSON in `user://` mit Version, Level, Upgrades und Marken; automatisch am Levelanfang; sicheres Schreiben, beschaedigte Dateien als `.bak`.
- F1-Menue: Hauptmenue, Test-Szenarien (`data/dev_scenarios/`, mit `based_on`, Testmodus mit eigener Datei), "Save state as scenario"; zwei Spalten.
- Endbildschirm fuehrt zum Titel, Startszene `boot` entfernt.

**v0.37 - 2026-11-12: Schritt 15: Level-Builder und Levelfolge**

- Level-Vorlage `scenes/levels/level_base.tscn` (Raum, Klonstation, Ausgang, Professor, Kamera, UI); neue Level als geerbte Szene, Kameragrenzen automatisch aus dem Boden.
- Ausgang (`level_exit`): Schiebetuer, Professor verschwindet darin, Abblenden ueber das Rastermuster, naechstes Level.
- Levelreihenfolge in `data/level_order.tres`, globales System `LevelFlow`; Hauptszene `scenes/boot.tscn` startet das erste Level, nach dem letzten ein vorlaeufiger Endbildschirm.
- Zwei Beispiel-Level, Bausteine-Tabelle und Anleitung zum Levelbau in der Doku (2.9).

**v0.36 - 2026-11-12: Schritt 14: Schrotthaufen und Upgrades**

- Globales System `Upgrades`: Radius (Drehregler) und Form (Cursor) werden freigeschaltet, bleiben beim Neustart des Levels erhalten, Kennungen fuer den Spielstand.
- Schrotthaufen (`scrap_heap`): funkelt, beim Beruehren wird das Upgrade eingebaut, Funken, Reste bleiben; Einblendung mit Texten aus `dialogues/upgrades.json`.
- Gesperrte Regler: Abdeckplatte statt Drehregler, Oszilloskop ohne Cursor.
- F1-Menue: "Unlock all upgrades", "Reset upgrades". Export-Filter fuer `dialogues/*.json`.
- Testlevel: zwei Schrotthaufen (Stufe: Radius, Block 1: Form).

**v0.35 - 2026-11-12: Schritt 12a: Toedlicher Laser, Lichtschranke blau**

- Toedlicher Laser (`deadly_laser`): Takt mit an, aus, Startversatz, Warnstrahl, optional dauerhaft an; laeuft mit der Zeitblase; Signal-Empfaenger; rot, dick, flackernd.
- Projektile koennen den Strahl aufhalten (Werfer-Parameter `projectiles_block_laser`, Standard aus).
- Lichtschranke auf Blau umgestellt (Strahl und Linse), neuer Platzhalter fuer den Laser-Sender.
- Testlevel: Laser bei x = 304.

**v0.34 - 2026-11-12: Drehregler begrenzt und magnetisch**

- Groesster Radius 128 -> 80 px (untere Haelfte des alten Bereichs); Skala des Drehreglers umfasst den neuen Bereich.
- Drehregler zeigt beim Klicken/Ziehen immer zur Maus (Luecke unten = naeherer Anschlag).
- Oszilloskop wieder mit festem Massstab (groesstes Ei reicht gerade bis an den Rand), kein Herauszoomen mehr noetig.

**v0.33 - 2026-11-12: Oszilloskop: Professor bleibt in der Mitte**

- Kreuz des Professors wieder fest in der Bildschirmmitte, Groesse des Kreises bleibt; nur wenn die Spitze des Eis sonst ueber den Rand ragt, zoomt die Anzeige heraus.

**v0.32 - 2026-11-12: Groessere Darstellung auf dem Oszilloskop**

- Das Ei steht mittig auf dem Bildschirm (Kreuz des Professors rueckt gegen die Streckrichtung), das groesste Ei reicht gerade von Rand zu Rand; der Kreis mit Startradius wird dadurch etwa 1,5-mal so gross.

**v0.31 - 2026-11-12: Kleineres Ei, Oszilloskop zeigt es immer ganz**

- Groesste Streckung 2,5 -> 2 (Ei hoechstens doppelt so lang wie der Kreis).
- Oszilloskop: Massstab aus groesstem Radius und groesster Streckung berechnet, das Ei ist immer vollstaendig zu sehen.

**v0.30 - 2026-11-11: Zeitblase als Ei in Cursorrichtung**

- Die Blase streckt sich in Richtung des Cursors (auch schraeg, z. B. Ecke x = y = 1) statt getrennt je Achse.
- Form ist ein Ei: Halbkreis um den Professor, schmaler Teil (halbe Ellipse) nach aussen. Beruehrungstest ueber das Umriss-Polygon; Oszilloskop zeigt dieselbe Form.

**v0.29 - 2026-11-11: Cursor auf dem Oszilloskop statt Schieberegler**

- Formregler: Die beiden Schieberegler sind entfallen, stattdessen ein in x und y beweglicher Cursor auf dem Oszilloskop (Klicken/Ziehen, Einrasten an den Mittellinien, Rechtsklick = Mitte). Oszilloskop auf 152 x 152 vergroessert.
- Sprungwerte: Die eingestellten Werte entsprechen bereits den Standardwerten, keine Aenderung noetig.

**v0.28 - 2026-11-11: Verzoegerten Absprung zurueckgenommen**

- Ausholen vor dem Sprung wieder entfernt (Steuerung fuehlte sich indirekt an): Sprung startet sofort, Absprung-Bild zeitgesteuert nach dem Abheben (`takeoff_time` 0,1 s wieder in den Animationswerten).

**v0.27 - 2026-11-11: Ausholen vor dem Sprung, Entwurf der Sprung-Bilder**

- Sprung beginnt erst nach dem Absprung-Bild: Ausholzeit `jump_windup_time` (0,1 s) in den Bewegungswerten; Coyote-Sprung und Kante waehrend des Ausholens springen sofort.
- Absprung-Zeit aus den Animationswerten entfernt (jetzt Teil der Bewegung), Landungszeit 0,1 s.
- Entwurf der 5 Sprung-Bilder in einer Kopie der Arbeitsdatei des Nutzers (ausserhalb des Repos), Hilfsebenen ausgefuellt.

**v0.26 - 2026-11-11: Sprunganimation nach Geschwindigkeit**

- Sprung (jetzt 5 Bilder) wird nach der senkrechten Geschwindigkeit gezeigt: Steigen, Hoehepunkt, Fallen; Absprung- und Landungsbild zeitgesteuert.
- Neuer Animator im Professor (`professor_animator.gd`), Werte in `data/professor_animation.tres` (Zeiten, Hoehepunkt-Geschwindigkeit, Bildnummern, Laufschwelle).
- Aseprite-Sync: `play_once` fuer den Sprung entfernt (nicht mehr noetig).

**v0.25 - 2026-11-11: Schritt 13, Formregler und Oszilloskop**

- Zeitblase mit Radius (32 bis 128 px) und einseitiger Streckung je Achse (Ei-Form, bis 2,5-facher Durchmesser); Erfassung und Zeichnung als Ellipse.
- Bedienfeld neu aufgebaut: Zeitregler, Oszilloskop (Leuchtspur der Blasenform, Tempo je Zeitstufe), vertikaler und horizontaler Schieberegler, Drehregler fuer den Radius; Rechtsklick setzt zurueck, Schieber rasten in der Mitte ein.
- Grenzen und Einrasten in `data/time_bubble_settings.tres`.

**v0.24 - 2026-11-11: Konzept Intro, Tutorial und neue Bausteine (nur Doku)**

- Intro als Comic zum Durchklicken ohne Text, vier Szenen; neue Pointe am Ende (Keycard war nie kaputt) (3.5).
- Tutorial-Level in der Werkstatt, Level baut der Nutzer selbst; neue Bausteine Wandhinweis, Interaktionstaste E, Fahrstuhl, Rohre-Tileset (2.2, 2.9).
- Toedlicher Laser im Takt geplant, Lichtschranke wird blau (2.4).
- Zeitblase spaeter als Shader mit Wobble und chromatischer Aberration (2.3, 1.7, 1.11).
- Neue Regel 17: Zeiten jedes Bausteins im Inspector einstellbar, mit Startversatz (1.4).
- Aufgabenliste: neue Schritte 12a, 16a, 19a, 19b; Schritte 17, 22, 23 angepasst.
- Aseprite-Sync: Professor exportiert wieder alle beim Speichern sichtbaren Ebenen, auch Hilfsebenen (zum Testen gewollt); `layers` bleibt als Option.

**v0.23 - 2026-11-09: Schritt 12, Zeitschaltuhr**

- Neu: Zeitschaltuhr (`time_switch`): Signal startet einen Countdown, sendet beim Start und beim Ablauf je ein Signal an ihre Ziele; Restzeit als Tortenstueck auf dem Ziffernblatt; reagiert auf die Zeitblase; Optionen Neustart, Autostart, Wiederholen.
- Testlevel: Trefferflaeche -> Zeitschaltuhr -> Tuer (2,5 s offen).
- Aseprite-Sync: Option `layers`, exportiert nur die Ebene `charakter`, auch wenn sie beim Speichern ausgeblendet ist (vorher landeten eingeblendete Hilfsebenen im Spiel).

**v0.22 - 2026-11-09: Sprunganimation, eigene Arbeitsdatei fuer den Sync**

- Sprunganimation (Platzhalter des Nutzers, 8 Bilder): laeuft in der Luft einmal ab dem Absprung und bleibt auf dem letzten Bild.
- Aseprite-Sync: `play_once` fuer einmalige Animationen (auch Aseprite-"Repeat"); lokale Ueberschreibung `data/aseprite_sync.local.cfg` (nicht im Repo) fuer eine Arbeitsdatei ausserhalb des Projekts, die beim Export ins Projekt kopiert wird.

**v0.21 - 2026-11-09: Aseprite-Sync**

- Editor-Plugin `addons/aseprite_sync`: exportiert die Aseprite-Datei des Professors beim Speichern automatisch als Sheet plus JSON und baut die SpriteFrames neu (Tags = Animationen, Bilddauern aus Aseprite).
- Live-Nachladen im laufenden Spiel (nur Debug-Start aus dem Editor).
- Liste der Dateien in `data/aseprite_sync.cfg`.

**v0.20 - 2026-11-09: Nachbesserungen Schritt 11**

- Fliegende Plattformen von unten durchspringbar (Einweg-Kollision).
- Farbige Umrandung zeitmanipulierter Objekte nur noch per F1-Schalter "Time markers" (Standard aus).
- Projektil-Werfer mit Ladebalken, der sich bis zum naechsten Schuss fuellt und auf die Zeitblase reagiert; Werfer-Sprite mit Fenster dafuer.
- Pendel: Kugel-Bild dreht sich nicht mehr mit.

**v0.19 - 2026-11-09: Schritt 11, Pendel und rotierende Gefahr**

- Neu: Pendel (`pendulum`) mit Stachelkugel, schwingt oder dreht sich; Laenge, Ausschlag, Periode, Startstellung und Drehrichtung im Inspector; reagiert auf die Zeitblase; im Editor sichtbar.
- Lichtschranken werden auch von Projektilen ausgeloest; Mitfliegen zaehlt als ein Durchqueren.
- Testlevel: Pendel unter Block 2, rotierende Stachelkugel am Boden vor der Tuer.

**v0.18 - 2026-11-09: Heller Testhintergrund, neue Bewegungswerte**

- Testlevel bekommt einen hellen Hintergrund (`b2ba90`, Node `TestBackground`), nur zum Testen; echte Level behalten die dunkle Grundfarbe.
- Bewegungswerte vom Nutzer eingestellt und als Standard uebernommen: Lauftempo 200 px/s, Steigzeit 0,35 s, hoechste Fallgeschwindigkeit 1000 px/s, kleiner Sprung x 0,6.

**v0.17 - 2026-11-09: Laufanimation, Projektil-Fehlbild, Mausrad**

- Professor-Sprite vom Nutzer aktualisiert: Idle neu, Laufanimation (8 Frames) dazu; Umschalten Idle/Lauf im Professor-Skript.
- Fehler behoben: Neue Projektile standen fuer ein Bild bei (0, 0); der Werfer setzt die Position jetzt vor dem Einhaengen.
- Zeitstufe zusaetzlich mit Shift + Mausrad einstellbar (hoch = schneller, runter = langsamer).

**v0.16 - 2026-11-08: Schritt 10, Trefferflaeche und Tuer**

- Neu: Trefferflaeche (`impact_switch`): Projektile loesen sie aus, sie sendet ein Signal an ihre Ziele und zeigt kurz Funken.
- Neu: Tuer (`door`): Signal-Empfaenger, reagiert auf die Zeitblase, wartet beim Schliessen, wenn jemand im Weg steht.
- Projektil meldet dem getroffenen Objekt den Aufprall (`on_projectile_hit()`).
- Senden an Ziele in `SignalSender` ausgelagert, Lichtschranke nutzt es ebenfalls.
- Testlevel: Tuer mit Sturz links der Lichtschranke, Trefferflaeche an der Prellwand; das Boden-Projektil schaltet die Tuer im Takt.

**v0.15 - 2026-11-08: Schritt 9 - Projektil und Projektil-Werfer**

- Werfer feuern im einstellbaren Takt grosse Projektile nach links oder
  rechts; Projektil und Werfer-Takt reagieren auf die Zeitblase.
- Auf dem Projektil kann man stehen und mitfliegen; seitliche Beruehrung ist
  toedlich, der Stoss von unten nicht; beim Aufprall verschwindet es.
- Neue Kollisionsebene 3 `projectile`; `Hazard` prueft jetzt jeden
  Physik-Schritt und erlaubt Ausnahmen.
- Testlevel: Werfer hoch oben (Mitfliegen ueber das Level) und am Boden
  rechts (mit Prellwand).
- Geprueft: automatischer Test (14 Pruefungen), Bildaufnahme, bisherige
  Tests, Palette, Exporte.

**v0.14 - 2026-11-07: Schritt 8 - Entwickler-Menue (F1)**

- F1 oeffnet das Entwickler-Menue (nur beim Start aus dem Editor):
  Unverwundbar, Level neu starten, Level-Auswahl.
- Strg + Linksklick setzt den Professor an die Mausposition.
- Standardschrift ohne Kantenglaettung, damit auch Text nur Palettenfarben
  hat.
- "Alle Upgrades" und Test-Szenarien folgen, sobald es Upgrades
  (Schritt 14) und Spielstaende (Schritt 16) gibt.
- Geprueft: automatischer Test (9 Pruefungen), Farbpruefung der
  Bildaufnahme (keine Fremdfarben), bisherige Tests, Exporte.

**v0.13 - 2026-11-07: Schritt 7 - Tod und Klonstation**

- Das Level beginnt in der Klonstation: Der Professor erscheint mit
  Klon-Strahl, kurz ohne Steuerung.
- Neue Gefahr Starkstrom-Bodenplatte (Luecke im Boden); Beruehrung ist
  toedlich.
- Tod: Professor flackert und verschwindet, nach kurzer Pause startet das
  Level neu an der Klonstation.
- Baustein `Hazard` fuer alle kuenftigen toedlichen Objekte.
- Festlegung: Nach dem Tod startet die Zeitstufe wieder auf normal.
- Geprueft: automatischer Test (10 Pruefungen: Erscheinen, Sperre, Tod,
  Neustart, Sprung ueber die Luecke), bisherige Tests, Bildaufnahmen,
  Palette, Exporte.

**v0.12 - 2026-11-07: Schritt 6 - Bedienfeld des Time Shifters**

- Shift halten oeffnet das Bedienfeld gross in der Mitte, das Spiel
  pausiert; loslassen schliesst es.
- Zeitregler wie eine Tankanzeige: per Mausklick oder Ziehen der Nadel
  langsam, normal oder schnell waehlen.
- Kleines Symbol oben links zeigt die aktuelle Stufe (1, 2, 3 Pfeile in der
  Farbe der Stufe).
- Die vorlaeufigen Tasten 1/2/3 sind entfallen.
- Geprueft: automatischer Test (12 Pruefungen: Pause, Klicks, Ziehen,
  Nadel, Symbol, Weiterlaufen), Bildaufnahmen, bisherige Tests, Palette,
  Exporte.

**v0.11 - 2026-11-07: Schritte 5 und 5a - Zeitblase und Lichtschranke**

- Zeitblase um den Professor mit drei Stufen (langsam, normal, schnell);
  Werte in `data/time_bubble_settings.tres`.
- Objekte, die die Blase beruehren, laufen langsamer (x 0,3) oder schneller
  (x 2) und bekommen einen Rahmen in der Farbe der Stufe.
- Erstes Spielobjekt: fliegende Plattform (`scenes/objects/`), man kann
  darauf mitfahren; zwei Stueck im Testlevel.
- Im Testlevel vorlaeufig Tasten 1/2/3 zum Umschalten der Stufe.
- Erstes echtes Professor-Sprite (vom Nutzer) mit Idle-Animation ersetzt
  den Platzhalter. Festlegung: Die Figur bleibt gross (ca. 30 x 57 px).
- Alles an die neue Groesse angepasst: Kollision 18 x 50, Laufen 160 px/s,
  Sprung ca. 100 px, Zeitblase Radius 80, Plattformen 64 px breit;
  Testlevel neu aufgeteilt (Stufe 3 Tiles, Bloecke mit 4 Tiles Platz
  darunter). Bisherige Werte (Schritt 4) dadurch ersetzt.
- Aufloesung auf 960 x 540 erhoeht (Fenster 1440 x 810, vorher 480 x 270;
  640 x 360 war ein Zwischenschritt), damit trotz grosser Figur viel Platz
  fuer Raetsel bleibt; Testlevel jetzt 80 x 34 Tiles.
- Neues Objekt Lichtschranke (Schritt 5a): Durchlaufen schaltet Ziele um,
  ein oder aus, auch als Einmal-Ausloeser. Fliegende Plattform kann jetzt
  warten (`active`) und an den Enden pausieren (`wait_time`).
- Geprueft: automatischer Test (12 Pruefungen, u. a. Tempo je Stufe, nur
  beruehrte Plattform betroffen, Beruehrung am Rand, Mitfahren),
  Bewegungstest und Erreichbarkeit im neuen Testlevel (inkl. Durchlaufen
  unter Bloecken), Lichtschranke (9 Pruefungen, Kante nur mit Plattform
  erreichbar), Bildaufnahmen, Palette, Exporte.

**v0.10 - 2026-11-05: Schritt 4 - Professor laeuft und springt**

- Platzhalter-Professor (16 x 32, Aseprite) mit Laufen (A/D) und Springen
  (Leertaste): kurz tippen = kleiner Sprung, Coyote Time, Sprungpuffer.
- Alle Bewegungswerte in der Datendatei `data/professor_movement.tres`.
- Kamera folgt dem Professor weich und bleibt in den Levelgrenzen; im
  Testlevel steht sie senkrecht fest (vorher 1-2 px Versatz beim Springen).
- Schwebende Bloecke im Testlevel tiefer bzw. naeher gesetzt, damit sie
  erreichbar sind.
- Geprueft: automatischer Test mit simulierten Tasten (11 Pruefungen, u. a.
  Sprunghoehe, kleiner Sprung, Coyote Time, Sprungpuffer, Kamera) und
  Erreichbarkeit der Bloecke; Palette; Exporte.

**v0.9 - 2026-11-05: Schritt 3 - Testlevel mit Boden und Kamera**

- Neues Testlevel (`scenes/test/test_level.tscn`, zwei Bildschirme breit)
  mit Boden, Waenden, Stufe und schwebenden Bloecken ist jetzt die
  Startszene; die Export-Testszene ist entfernt.
- Platzhalter-Tileset mit drei Tiles, erstellt in Aseprite aus der
  Palette; Tiles haben Kollision auf Ebene 1 "world".
- Kamera mit Grenzen am Levelrand, laeuft im Physik-Takt.
- Neues Werkzeug `tools/check_palette.gd` prueft alle Grafiken auf die
  Palette.
- Geprueft: Bildaufnahme des Levels, Palettenpruefung (auch Gegenprobe mit
  falscher Farbe), Exporte fuer Browser und Windows ohne Fehler.

**v0.8 - 2026-11-04: Schritt 2 - Export fuer Browser und Windows**

- Export-Voreinstellungen "Web" (ohne Threads, fuer itch.io) und "Windows"
  (eine Exe) angelegt; Ausgabe nach `build/`.
- Vorlaeufige Testszene zeigt Plattform und Aufloesung an.
- Neue strikte Regel: nur Farben der Palette Resurrect 64
  (`graphics/palettes/`); Startbildschirm deshalb ohne Godot-Logo in
  Palettenfarbe. Ausnahme: Die Zeitblase darf halbtransparent sein
  (Mischfarben erlaubt, voraussichtlich als Shader).
- Geprueft: beide Exporte ohne Fehler; Windows-Build startet; Web-Export
  wird lokal ausgeliefert. Nutzer hat Browser und Windows erfolgreich
  getestet.

**v0.7 - 2026-11-04: Schritt 1 - Projekt anlegen**

- Godot-Projekt "Time Shifter" angelegt (Godot 4.8-dev6).
- Einstellungen: 480 x 270, Fenster 960 x 540, Skalierung `canvas_items`
  mit festem Seitenverhaeltnis, scharfe Pixel, Renderer Compatibility,
  Physik-Interpolation an.
- Geprueft: Projekt laedt ohne Fehler; alle Einstellungen per Skript
  ausgelesen und bestaetigt.

**v0.6 - 2026-11-04: Aufgabenliste erstellt**

- Aufgabenliste mit 26 Schritten in vier Meilensteinen bis zur Abgabe
  (Fundament 10.11., Vertical Slice 17.11., Inhalt und Grafik 24.11., Ton und
  Abgabe 28.11., Puffer bis 01.12.).
- Regel: Haengt ein Meilenstein deutlich zurueck, wird der Umfang gekuerzt,
  nicht der Puffer.

**v0.5 - 2026-11-04: Festlegung: Titel, Sprache, Aufloesung, Arbeitsweise**

- Arbeitstitel "Time Shifter".
- Spiel nur auf Englisch; Doku und Code-Kommentare bleiben Deutsch.
- Pixel Art in 480 x 270 mit 16er-Tiles, Renderer Compatibility.
- Kenntnisstand des Nutzers eingetragen (erste kleine Godot-Spiele,
  Basiskenntnisse GDScript).
- Commit erst, wenn der Nutzer mit einem Schritt zufrieden ist; nicht jeder
  Teilschritt einzeln.

**v0.4 - 2026-11-04: Festlegung: Spielkonzept aus dem Brainstorming**

- Thema der Jam: SHIFT; Umsetzung als "Time Shifter" mit Shift-Taste als
  "Kupplung".
- Spielkonzept: humorvoller 2D-Puzzle-Plattformer in Pixel Art; ein
  Professor steuert eine formbare Zeitblase, um aus seinem Labor nach oben
  zur Pizza zu kommen.
- Mechaniken, Spielobjekte, Steuerung (vorlaeufig), Klonstation als
  Checkpoint, Speichern und Titelbildschirm festgehalten.
- Story mit Intro, Bereichen (Werkstatt, Selbstschussanlage, Teslakammer)
  und Fahrstuhl-Abspann eingetragen; Glossar angelegt.

**v0.3 - 2026-11-01: Ordnerstruktur angelegt**

- Ordner aus 1.5 angelegt (Szenen, Skripte, Grafik, Audio, Schriften, Daten,
  Texte, Ablage `_inbox/`, Hilfsskripte `tools/`); noch kein Godot-Projekt.
- Blender 5.1 und Aseprite 1.3.18 als Werkzeuge eingetragen; ob sie genutzt
  werden, entscheidet sich mit dem Thema.

**v0.2 - 2026-11-01: Festlegung: Engine-Version und Zielplattformen**

- Engine bleibt bewusst bei Godot 4.8-dev6 (kein Wechsel auf Beta oder
  Stable ohne Absprache).
- Zielplattformen: Browser (Web-Export auf itch.io) und Windows-PC.

**v0.1 - 2026-11-01: Projektstart (Vorbereitung)**

- Oeffentliches Repo eingerichtet, Teilnahme an der Game Off 2026 erfolgt;
  Termine und Jam-Regeln festgehalten (1.11).
- Strikte Vorgabe: keine persoenlichen Daten im oeffentlichen Repo, einzige
  Kennung ist das Pseudonym "Nidrakon" (neue Regel 15, Abschnitt 1.12).
- Technische Basis: Godot 4.8 (exakte Version offen), GDScript, itch.io.
- Neue Regel 16: Jam-Regeln und Deadline haben Vorrang.
- Arbeitstitel, Leitvision und Aufgabenliste folgen nach Bekanntgabe des
  Themas. Noch kein Code geschrieben.
