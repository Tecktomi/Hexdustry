function panel_campanna_tecnologia(xpos = 0, ypos = 0, param = {cx : 0, y1 : 0, y2 : 0, marca : -1}){
	with control{
		var a, b, c, width, _x, _color, _capa = (mouse_y > param.y1 and mouse_y < param.y2) ? 0 : -1
		var len_tecnologia_nivel_edificios = array_length(tecnologia_nivel_edificios)
		for(a = 0; a < len_tecnologia_nivel_edificios; a++){
			ypos += 60
			width = array_length(tecnologia_nivel_edificios[a])
			for(b = 0; b < width; b++){
				c = tecnologia_nivel_edificios[a, b]
				_x = param.cx + 60 * b - 30 * (width - 1)
				if campanna_tecnologia[c]
					_color = ui_boton_verde
				else if not campanna_investigable(c)
					_color = ui_boton_rojo
				else if campanna_alcanza(edificio_precio_id[c], tecnologia_campanna_num[c])
					_color = ui_color_lava
				else
					_color = ui_boton_gris
				if draw_nodo_tecnologia(_x, ypos, _color, c, _capa, hover_campanna_tecnologia, {c : c})
					investigar_campanna(c)
				if c = param.marca
					draw_resaltar(_x - 28, ypos - 28, _x + 28, ypos + 28)
			}
		}
		ypos += 60
		return [xpos, ypos]
	}
}