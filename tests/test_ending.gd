extends SceneTree
# Automatischer Test: Ende. Comic (Pointe mit der Keycard), danach faehrt
# der Professor im Fahrstuhl nach unten, daneben laufen die Credits, dazu
# die Fahrstuhlmusik (Song 6). Im Comic davor laeuft Song 9.
var fails := 0
func check(name: String, ok: bool, info := "") -> void:
	print(("PASS " if ok else "FAIL ") + name + "  (" + info + ")")
	if not ok: fails += 1


func _initialize() -> void:
	await process_frame
	root.get_node("SaveGame").test_mode = true
	var sfx = root.get_node("Sfx")
	sfx.stop_music()
	change_scene_to_file("res://scenes/ui/ending.tscn")
	await process_frame
	await process_frame
	var ending = current_scene
	check("Comic: Song 9, noch keine Fahrstuhlmusik", sfx.get_music_id() == ending.COMIC_MUSIC and sfx.get_music_id() != 6, str(sfx.get_music_id()))
	while ending.get_step() < ending.STEPS.size() - 1:
		ending.next_step()
	await process_frame
	check("Letzter Schritt ist der Fahrstuhl", ending.STEPS[ending.get_step()] == ["e4"], str(ending.STEPS[ending.get_step()]))
	check("Fahrstuhl-Panel sichtbar", ending._panels.has("e4") and ending._panels["e4"].texture.atlas.get_width() > 220)
	# Bilddauern aus Aseprite (ending_e4.json): Biss, dann langes Kauen
	var durations: PackedFloat32Array = ending._panels["e4"].get_meta("durations")
	var total := 0.0
	for d in durations: total += d
	check("Fahrstuhl: Bilddauern aus der JSON", durations.size() == ending._panels["e4"].get_meta("frames") and durations.size() > 16, str(durations.size()))
	check("Fahrstuhl: Schleife dauert mehrere Sekunden", total > 5.0, str(total))
	check("Bild nach Zeit: Anfang = 0", ending._frame_at(durations, 0.0) == 0)
	check("Bild nach Zeit: nach einer Runde wieder 0", ending._frame_at(durations, total + 0.01) == 0)
	check("Bild nach Zeit: kurz vor Schluss das letzte", ending._frame_at(durations, total - 0.01) == durations.size() - 1)
	# Kabine schaukelt fluessig (Bruchteile eines Pixels, kleine Schritte)
	# innerhalb von RIDE_RANGE; der Rahmen liegt fest darueber.
	var lo := 0.0
	var hi := 0.0
	var max_step := 0.0
	var last: float = ending._ride_offset(0.0)
	for i in 600:
		var y: float = ending._ride_offset(1.0 / 60.0)
		lo = minf(lo, y)
		hi = maxf(hi, y)
		max_step = maxf(max_step, absf(y - last))
		last = y
	check("Kabine schaukelt im Bereich", hi <= ending.RIDE_RANGE + 0.001 and lo >= -ending.RIDE_RANGE - 0.001 and hi - lo > ending.RIDE_RANGE, "%.2f .. %.2f" % [lo, hi])
	check("Kabine schaukelt fluessig", max_step < 0.15, "%.3f" % max_step)
	var e4: TextureRect = ending._panels["e4"]
	check("Fahrstuhl: Shader und fester Rahmen", e4.material is ShaderMaterial and e4.has_node("Frame") and e4.position == ending.SLOT_LEFT)
	check("Credits laufen", ending.phase == ending.Phase.CREDITS)
	check("Fahrstuhlmusik (Song 6)", sfx.get_music_id() == 6, str(sfx.get_music_id()))
	var y0: float = ending._credits.position.y
	for i in 30: await process_frame
	check("Credits scrollen nach oben", ending._credits.position.y < y0)
	ending.skip_to_end()
	check("Esc: THE END", ending.phase == ending.Phase.END)
	sfx.stop_music()
	DirAccess.remove_absolute("user://savegame_test.json")
	print("Fehler: %d" % fails)
	quit(1 if fails else 0)
