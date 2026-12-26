function scroll_enciclopedia_categoria(a = 0, param = {xpos : 140, ypos : 0, _this_input_layer : 0, orden : undefined, nombres : array_create(0, ""), sprites : undefined, link : 0, icono_y : 0}){
	with control{
		var i = is_undefined(param.orden) ? a : param.orden[a], _xpos = param.xpos
		if not is_undefined(param.sprites){
			draw_sprite_stretched(param.sprites[i], 0, param.xpos - 20, param.ypos + param.icono_y, DEVISE ? 18 : 36, DEVISE ? 18 : 36)
			_xpos += 10
		}
		if draw_boton(_xpos, param.ypos, param.nombres[i],,,, false, param._this_input_layer)
			enciclopedia_link(param.link, i)
		param.ypos += editor_item_size
	}
	return -1
}
