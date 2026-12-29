function panel_enciclopedia_recurso(xpos = 0, ypos = 0, param = {_this_input_layer : 0}){
	with control{
		var ei = enciclopedia_item, acciones = array_create(0, enciclopedia_link), t = "", lista = "", a = 0, aa = 0
		draw_set_font(font_titulo)
		ypos = draw_text_ypos(xpos + 10, ypos, recurso_nombre[ei])
		draw_set_font(font_normal)
		t = recurso_descripcion[ei]
		if recurso_combustion[ei] > 0
			t += $"\n{L.enciclopedia_combustible} {recurso_combustion[ei] / 60}[s]"
		t += $"\n{L.enciclopedia_usado_en}"
		for(a = 0; a < edificio_max; a++){
			aa = edi_sort[a]
			if not edificio_input_all[aa] and array_contains(edificio_input_id[aa], ei)
				t += "\n " + texto_item(4, aa, acciones, false)
		}
		t += $"\n{L.enciclopedia_producido_en}:"
		for(a = 0; a < edificio_max; a++){
			aa = edi_sort[a]
			if not edificio_output_all[aa] and array_contains(edificio_output_id[aa], ei)
				t += "\n " + texto_item(4, aa, acciones, false)
		}
		lista = ""
		for(a = 0; a < edificio_max; a++){
			aa = edi_sort[a]
			if array_contains(edificio_precio_id[aa], ei)
				lista += "\n " + texto_item(4, aa, acciones, false)
		}
		t += lista = "" ? $"\n{L.enciclopedia_inutil}" : $"\n{L.enciclopedia_necesario_para_construir}:{lista}"
		lista = ""
		for(a = 0; a < dron_max; a++)
			if array_contains(dron_precio_id[a], ei)
				lista += "\n " + texto_item(6, a, acciones, false)
		if lista != ""
			t += $"\n{L.enciclopedia_necesario_para_producir}:{lista}"
		ypos = draw_texto(xpos + 10, ypos, 0, t, param._this_input_layer, acciones)
		draw_sprite_ext(recurso_sprite[ei], 0, room_width - 200, 200, 4, 4, 0, c_white, 1)
		return [xpos, ypos]
	}
}
