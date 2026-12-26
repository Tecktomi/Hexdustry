function panel_enciclopedia_tecnologia(xpos = 0, ypos = 0, param = {_this_input_layer : 0}){
	with control{
		var _this_input_layer = param._this_input_layer, a, b, c, width, _color
		sprite_boton_text = ""
		draw_set_font(font_titulo)
		ypos = draw_text_ypos(120, ypos, L.enciclopedia_tecnologia)
		draw_set_font(font_normal)
		var len_tecnologia_nivel_edificios = array_length(tecnologia_nivel_edificios)
		for(a = 0; a < len_tecnologia_nivel_edificios; a++){
			ypos += 60
			width = array_length(tecnologia_nivel_edificios[a])
			for(b = 0; b < width; b++){
				c = tecnologia_nivel_edificios[a, b]
				if edificio_tecnologia[jugador, c]
					_color = ui_boton_verde
				else if edificio_tecnologia_desbloqueable[jugador, c]
					_color = ui_color_lava
				else
					_color = ui_boton_rojo
				if draw_nodo_tecnologia(room_width / 2 + 60 * b - 30 * (width - 1), ypos, _color, c, _this_input_layer, hover_sprite_boton_text, {a : edificio_nombre[c]}){
					enciclopedia_link(4, c)
					return [xpos, ypos]
				}
			}
		}
		ypos += 60
		draw_text_background(mouse_x + 20, mouse_y, sprite_boton_text)
		return [xpos, ypos]
	}
}