shader_type canvas_item;
// Pixelart fluessig um Bruchteile eines Bildpixels verschieben (Fahrstuhl im
// Abspann, Doku 3.5). Die Kanten bleiben scharf: Nur genau an der Grenze
// zweier Bildpixel werden die beiden Nachbarfarben ueber einen
// Bildschirmpixel gemischt. Braucht texture_filter = LINEAR am Node.

// Verschiebung des Inhalts in Bildpixeln (positiv = nach rechts/unten).
uniform vec2 offset = vec2(0.0);

void fragment() {
	vec2 size = vec2(textureSize(TEXTURE, 0));
	vec2 px = UV * size - offset;
	vec2 seam = floor(px + 0.5);
	px = seam + clamp((px - seam) / fwidth(px), -0.5, 0.5);
	COLOR = texture(TEXTURE, px / size);
}
