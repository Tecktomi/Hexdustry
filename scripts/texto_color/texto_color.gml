function texto_color(nombre){
	var v = 0, d = 0, i = 0
	if nombre = ""
		return -1
	if string_length(nombre) = 7 and string_char_at(nombre, 1) = "#"{
		for(i = 2; i <= 7; i++){
			d = string_pos(string_upper(string_char_at(nombre, i)), "0123456789ABCDEF") - 1
			if d < 0
				return undefined
			v = v * 16 + d
		}
		return make_color_rgb(v >> 16, (v >> 8) & 255, v & 255)
	}
	return control.texto_colores[? nombre]
}
