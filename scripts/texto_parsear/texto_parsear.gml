function texto_parsear(texto){
	static etiquetas = ["sprite{", "color{", "enlace", "fin_boton", "boton", "sprite_boton{"], largos = [7, 6, 6, 9, 5, 13]
	with control{
		var tokens = array_create(0, 0), n = string_length(texto), inicio = 1, pos = string_pos("/", texto), trozo = "", j, k, etiqueta, arg = "", cierre, botones = 0, abierto = false, v, lineas
		while true{
			if pos = 0
				trozo += string_copy(texto, inicio, n - inicio + 1)
			else{
				trozo += string_copy(texto, inicio, pos - inicio)
				if string_char_at(texto, pos + 1) = "/"{
					trozo += "/"
					inicio = pos + 2
					pos = inicio > n ? 0 : string_pos_ext("/", texto, inicio)
					continue
				}
				etiqueta = ""
				for(k = 0; k < 6; k++)
					if string_copy(texto, pos + 1, largos[k]) = etiquetas[k]{
						etiqueta = etiquetas[k]
						j = pos + 1 + largos[k]
						break
					}
				if etiqueta = "sprite{" or etiqueta = "color{" or etiqueta = "sprite_boton{"{
					cierre = string_pos_ext("}", texto, j)
					if cierre > 0{
						arg = string_copy(texto, j, cierre - j)
						j = cierre + 1
					}
					else
						etiqueta = ""
				}
				if etiqueta = ""{
					trozo += "/"
					inicio = pos + 1
					pos = inicio > n ? 0 : string_pos_ext("/", texto, inicio)
					continue
				}
			}
			if trozo != ""{
				lineas = string_split(trozo, "\n")
				var len_lineas = array_length(lineas)
				for(k = 0; k < len_lineas; k++){
					if k > 0
						array_push(tokens, TEXTO_SALTO, 0)
					if lineas[k] != ""
						array_push(tokens, TEXTO_PALABRA, lineas[k])
				}
				trozo = ""
			}
			if pos = 0
				break
			if etiqueta = "color{"{
				v = texto_color(arg)
				if is_undefined(v)
					show_debug_message($"texto_parsear: color desconocido {arg}")
				else
					array_push(tokens, TEXTO_COLOR, v)
			}
			else if etiqueta = "sprite{" or etiqueta = "sprite_boton{"{
				v = texto_sprites[? arg]
				if is_undefined(v)
					show_debug_message($"texto_parsear: sprite desconocido {arg}")
				else if etiqueta = "sprite{" or abierto
					array_push(tokens, TEXTO_SPRITE, v)
				else
					array_push(tokens, TEXTO_BOTON, botones++, TEXTO_SPRITE, v, TEXTO_FIN_BOTON, 0)
			}
			else if etiqueta = "fin_boton"{
				if abierto
					array_push(tokens, TEXTO_FIN_BOTON, 0)
				abierto = false
			}
			else if not abierto{
				abierto = true
				array_push(tokens, etiqueta = "boton" ? TEXTO_BOTON : TEXTO_ENLACE, botones++)
			}
			inicio = j
			pos = inicio > n ? 0 : string_pos_ext("/", texto, inicio)
		}
		if abierto
			array_push(tokens, TEXTO_FIN_BOTON, 0)
		return {tokens : tokens, botones : botones}
	}
}
