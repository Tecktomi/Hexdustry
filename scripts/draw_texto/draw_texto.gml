function draw_texto(x, y, ancho, texto, _input_layer = 0, _acciones = []){
	with control{
		var clave = $"{ancho}|{draw_get_font()}|{texto}", m = texto_cache[? clave]
		if is_undefined(m){
			if ds_map_size(texto_cache) >= TEXTO_CACHE_MAX
				ds_map_clear(texto_cache)
			m = texto_maquetar(texto_parsear(texto), ancho)
			texto_cache[? clave] = m
		}
		var cmds = m.cmds, rects = m.rects, color = draw_get_color(), hover = -1, pulsado = false, i, j, r, c
		if _input_layer = input_layer
			for(i = 0; i < array_length(rects) and hover < 0; i++){
				r = rects[i]
				for(j = 0; j < array_length(r); j += 4)
					if mouse_x > x + r[j] and mouse_y > y + r[j + 1] and mouse_x < x + r[j + 2] and mouse_y < y + r[j + 3]{
						hover = i
						break
					}
			}
		for(i = 0; i < array_length(rects); i++){
			r = rects[i]
			for(j = 0; j < array_length(r); j += 4){
				draw_set_color(i = hover ? ui_boton_gris_hover : ui_boton_gris)
				draw_roundrect(x + r[j], y + r[j + 1], x + r[j + 2], y + r[j + 3], false)
				draw_set_color(ui_sombra)
				draw_roundrect(x + r[j], y + r[j + 1], x + r[j + 2], y + r[j + 3], true)
			}
		}
		for(i = 0; i < array_length(cmds); i += 6){
			c = cmds[i + 4]
			draw_set_color(c = -1 ? color : c)
			if cmds[i] = 0
				draw_text(x + cmds[i + 1], y + cmds[i + 2], cmds[i + 3])
			else
				draw_sprite_stretched(cmds[i + 3], 0, x + cmds[i + 1], y + cmds[i + 2], m.h, m.h)
		}
		draw_set_color(color)
		text_x = m.ancho
		text_y = m.alto
		if hover >= 0{
			cursor = cr_handpoint
			if DEVISE{
				if mouse_check_button_pressed(mb_left){
					mouse_clear(mb_left)
					pulsado = true
				}
			}
			else{
				r = rects[hover]
				for(j = 0; j < array_length(r) and not pulsado; j += 4)
					pulsado = toque_click(x + r[j], y + r[j + 1], x + r[j + 2], y + r[j + 3])
			}
			if pulsado and hover * 2 + 1 < array_length(_acciones)
				_acciones[hover * 2](_acciones[hover * 2 + 1])
		}
		return y + m.alto
	}
}
