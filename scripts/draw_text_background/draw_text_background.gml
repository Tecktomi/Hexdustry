function draw_text_background(x, y, text, dinamic = true){
	var color = 0, height = 0, width = 0, xx = 0, yy = 0, m = undefined
	text = string_trim_end(string(text))
	if grafic_hideui or text = ""
		return undefined
	if string_starts_with(text, "\n")
		text = string_delete(text, 1, 1)
	m = string_pos("/", text) = 0 ? undefined : texto_preparar(text)
	color = draw_get_color()
	height = is_undefined(m) ? string_height(text) : m.alto
	width = is_undefined(m) ? string_width(text) : m.ancho
	xx = draw_get_halign() = fa_left ? 0 : (draw_get_halign() = fa_center ? width / 2 : width)
	yy = draw_get_valign() = fa_top ? 0 : (draw_get_valign() = fa_middle ? height / 2 : height)
	if dinamic{
		x = clamp(x, xx, room_width + xx - width)
		y = clamp(y, yy, room_height + yy - height)
	}
	draw_set_color(ui_sombra)
	draw_set_alpha(0.5)
	draw_rectangle(x - xx, y - yy, x + width - xx, y + height - yy, false)
	draw_set_alpha(1)
	draw_rectangle(x - xx, y - yy, x + width - xx, y + height - yy, true)
	draw_set_color(ui_texto)
	if is_undefined(m)
		draw_text(x, y, text)
	else
		texto_dibujar(m, x, y)
	draw_set_color(color)
}
