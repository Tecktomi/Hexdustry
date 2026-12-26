function panel_enciclopedia_edificio(xpos = 0, ypos = 0, param = {_this_input_layer : 0, _tecnologia : false}){
	with control{
		var ei = enciclopedia_item, _this_input_layer = param._this_input_layer, _tecnologia = param._tecnologia
		var a, b, t, acciones
		draw_set_font(font_titulo)
		ypos = draw_text_ypos(xpos + 10, ypos, edificio_nombre[ei])
		draw_set_font(font_normal)
		ypos = draw_text_ypos(xpos + 10, ypos, edificio_descripcion[ei]) + 10
		ypos = draw_text_ypos(xpos + 10, ypos, $"{L.enciclopedia_vida}: {edificio_vida[ei]}")
		ypos = draw_text_ypos(xpos + 10, ypos, $"{L.enciclopedia_size}: {edificio_size[ei]}")
		if array_length(edificio_precio_id[ei]) > 0{
			t = $"{L.enciclopedia_coste_construccion}:"
			acciones = array_create(0, enciclopedia_link)
			var len_edificio_precio_id = array_length(edificio_precio_id[ei])
			for(a = 0; a < len_edificio_precio_id; a++)
				t += "\n " + texto_item(3, edificio_precio_id[ei, a], acciones, false, $"{edificio_precio_num[ei, a]} ")
			ypos = draw_texto(xpos + 10, ypos + 10, 0, t, _this_input_layer, acciones)
		}
		if array_length(edificio_input_id[ei]) > 0{
			t = $"{L.enciclopedia_consume}:"
			acciones = array_create(0, enciclopedia_link)
			var len_edificio_input_id = array_length(edificio_input_id[ei])
			for(a = 0; a < len_edificio_input_id; a++)
				t += "\n " + texto_item(3, edificio_input_id[ei, a], acciones, false)
			ypos = draw_texto(xpos + 10, ypos + 10, 0, t, _this_input_layer, acciones)
		}
		if array_length(edificio_output_id[ei]) > 0 and not (edificio_input_all[ei] and edificio_output_all[ei]){
			t = $"{L.enciclopedia_produce}:"
			acciones = array_create(0, enciclopedia_link)
			var len_edificio_output_id = array_length(edificio_output_id[ei])
			for(a = 0; a < len_edificio_output_id; a++)
				t += "\n " + texto_item(3, edificio_output_id[ei, a], acciones, false)
			ypos = draw_texto(xpos + 10, ypos + 10, 0, t, _this_input_layer, acciones)
		}
		if edificio_energia[ei]{
			ypos += 10
			if edificio_energia_consumo[ei] != 0
				ypos = draw_texto(xpos + 10, ypos, 0, $"{edificio_energia_consumo[ei] > 0 ? L.enciclopedia_consume : L.enciclopedia_produce} {abs(edificio_energia_consumo[ei])} {texto_colorear(L.red_energia, "ui_color_energia")}/s")
		}
		if edificio_flujo[ei]{
			ypos += 10
			t = ""
			var len_edificio_flujo_liquido = array_length(edificio_flujo_liquido[ei])
			for(a = 0; a < len_edificio_flujo_liquido; a++)
				t += (t = "" ? "" : " & ") + texto_liquido(edificio_flujo_liquido[ei, a])
			if t = ""
				t = L.flujo_liquido
			if edificio_flujo_consumo[ei] != 0
				ypos = draw_texto(xpos + 10, ypos, 0, $"{edificio_flujo_consumo[ei] > 0 ? L.enciclopedia_consume : L.enciclopedia_produce} {abs(edificio_flujo_consumo[ei])} {t}/s")
		}
		if ((_tecnologia and edificio_tecnologia[jugador, ei]) or cheat) and draw_boton(xpos + 10, ypos + 40, L.enciclopedia_construir, ui_verde,,,, _this_input_layer){
			enciclopedia = 0
			input_layer = 0
			build_index = ei
			build_dir = 0
		}
		draw_sprite_ext(edificio_sprite[ei], 0, room_width - 200, 200, 2, 2, 0, c_white, 1)
		if edificio_armas[ei] and ei != id_onda_de_choque
			if edificio_size[ei] mod 2 = 0
				draw_sprite_ext(edificio_sprite_2[ei], 0, room_width - 200 + 16, 200 + 24, 2, 2, 0, c_white, 1)
			else if edificio_size[ei] = 2.5
				draw_sprite_ext(edificio_sprite_2[ei], 0, room_width - 200 + 24, 200 + 14, 2, 2, 0, c_white, 1)
			else
				draw_sprite_ext(edificio_sprite_2[ei], 0, room_width - 200, 200, 2, 2, 0, c_white, 1)
		var _fin = ypos + (((_tecnologia and edificio_tecnologia[jugador, ei]) or cheat) ? 80 : 10)
		if _tecnologia and tecnologia{
			sprite_boton_text = ""
			var size = array_length(tecnologia_prev[ei])
			xpos = 800
			ypos = 200
			for(a = 0; a < size; a++){
				b = tecnologia_prev[ei, a]
				if edificio_tecnologia[jugador, b]
					draw_set_color(ui_boton_verde)
				else if edificio_tecnologia_desbloqueable[jugador, b]
					draw_set_color(ui_color_lava)
				else
					draw_set_color(ui_boton_rojo)
				draw_line(xpos + 50 * a - 25 * (size - 1), ypos, xpos, ypos + 100)
				draw_circle(xpos + 50 * a - 25 * (size - 1), ypos, 25, false)
				draw_set_color(ui_fondo)
				draw_circle(xpos + 50 * a - 25 * (size - 1), ypos, 25, true)
				if draw_sprite_boton(edificio_sprite[b],, xpos - 20 + 50 * a - 25 * (size - 1), ypos - 20, 40, 40, _this_input_layer, hover_sprite_boton_text, {a : edificio_nombre[b]}){
					enciclopedia_link(4, b)
					return [xpos, ypos]
				}
				draw_text_background(mouse_x + 20, mouse_y, sprite_boton_text)
			}
			size = array_length(tecnologia_next[ei])
			for(a = 0; a < size; a++){
				b = tecnologia_next[ei, a]
				if edificio_tecnologia[jugador, b]
					draw_set_color(ui_boton_verde)
				else if edificio_tecnologia_desbloqueable[jugador, b]
					draw_set_color(ui_color_lava)
				else
					draw_set_color(ui_boton_rojo)
				draw_line(xpos + 50 * a - 25 * (size - 1), ypos + 200, xpos, ypos + 100)
				draw_circle(xpos + 50 * a - 25 * (size - 1), ypos + 200, 25, false)
				draw_set_color(ui_fondo)
				draw_circle(xpos + 50 * a - 25 * (size - 1), ypos + 200, 25, true)
				if draw_sprite_boton(edificio_sprite[b],, xpos - 20 + 50 * a - 25 * (size - 1), ypos + 180, 40, 40, _this_input_layer, hover_sprite_boton_text, {a : edificio_nombre[b]}){
					enciclopedia_link(4, b)
					return [xpos, ypos]
				}
				draw_text_background(mouse_x + 20, mouse_y, sprite_boton_text)
			}
			if edificio_tecnologia[jugador, ei]
				draw_set_color(ui_boton_verde)
			else if edificio_tecnologia_desbloqueable[jugador, ei]{
				var flag = true, temp_text = ""
				if not cheat{
					var len_tecnologia_precio_id = array_length(tecnologia_precio_id[ei])
					for(a = 0; a < len_tecnologia_precio_id; a++){
						temp_text += $"\n{recurso_nombre[tecnologia_precio_id[ei, a]]}: {round(tecnologia_precio_num[ei, a] * tecnologia_precio_multiplicador)}"
						if jugador_recursos[jugador, tecnologia_precio_id[ei, a]] < round(tecnologia_precio_num[ei, a] * tecnologia_precio_multiplicador){
							flag = false
							temp_text += " !!"
						}
					}
				}
				draw_set_valign(fa_middle)
				if draw_boton(xpos + 100, ypos + 100, (flag ? L.enciclopedia_investigar : L.almacen_sin_recursos) + temp_text, flag ? ui_verde : ui_rojo,,,, _this_input_layer) and flag
					investigar(ei, true)
				draw_set_valign(fa_top)
				draw_set_color(ui_color_lava)
			}
			else
				draw_set_color(ui_boton_rojo)
			draw_circle(xpos, ypos + 100, 25, false)
			draw_set_color(ui_fondo)
			draw_circle(xpos, ypos + 100, 25, true)
			draw_sprite_stretched(edificio_sprite[ei], 0, xpos - 20, ypos + 80, 40, 40)
		}
		return [xpos, _fin]
	}
}