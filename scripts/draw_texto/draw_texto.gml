function draw_texto(x, y, ancho, texto, _input_layer = 0, _acciones = array_create(0, enciclopedia_link)){
	with control{
		var n = 0, hover = -1, i = 0, j = 0, len = 0, color = 0, pulsado = false, rects = array_create(0, array_create(0, 0)), r = array_create(0, 0)
		var m = {alto : 0, ancho : 0, fondos : array_create(0, 0), rects : array_create(0, array_create(0, 0))}
		if ancho <= 0 and string_pos("/", texto) = 0{
			draw_text(x, y, texto)
			text_x = string_width(texto)
			text_y = string_height(texto)
			return y + text_y * (draw_get_valign() = fa_top ? 1 : (draw_get_valign() = fa_middle ? 0.5 : 0))
		}
		m = texto_preparar(texto, ancho)
		rects = m.rects
		n = array_length(rects)
		if n > 0{
			if _input_layer = input_layer
				for(i = 0; i < n and hover < 0; i++){
					r = rects[i]
					len = array_length(r)
					for(j = 0; j < len; j += 4)
						if mouse_x > x + r[j] and mouse_y > y + r[j + 1] and mouse_x < x + r[j + 2] and mouse_y < y + r[j + 3]{
							hover = i
							break
						}
				}
			color = draw_get_color()
			for(i = 0; i < n; i++){
				if not m.fondos[i]
					continue
				r = rects[i]
				len = array_length(r)
				for(j = 0; j < len; j += 4){
					draw_set_color(i = hover ? ui_boton_gris_hover : ui_boton_gris)
					draw_roundrect(x + r[j], y + r[j + 1], x + r[j + 2], y + r[j + 3], false)
					draw_set_color(ui_sombra)
					draw_roundrect(x + r[j], y + r[j + 1], x + r[j + 2], y + r[j + 3], true)
				}
			}
			draw_set_color(color)
		}
		texto_dibujar(m, x, y)
		text_x = m.ancho
		text_y = m.alto
		if hover >= 0{
			r = rects[hover]
			cursor = cr_handpoint
			if not m.fondos[hover]{
				len = array_length(r)
				for(j = 0; j < len; j += 4)
					draw_line(x + r[j], y + r[j + 3] - 4, x + r[j + 2], y + r[j + 3] - 4)
			}
			if DEVISE{
				if mouse_check_button_pressed(mb_left){
					mouse_clear(mb_left)
					pulsado = true
				}
			}
			else{
				len = array_length(r)
				for(j = 0; j < len and not pulsado; j += 4)
					pulsado = toque_click(x + r[j], y + r[j + 1], x + r[j + 2], y + r[j + 3])
			}
			if pulsado and hover * 2 + 1 < array_length(_acciones)
				_acciones[hover * 2](_acciones[hover * 2 + 1])
		}
		return y + m.fin
	}
}
