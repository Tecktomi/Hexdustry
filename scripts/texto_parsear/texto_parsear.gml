function texto_parsear(texto){
	static etiquetas = ["sprite_boton", "fin_boton", "sprite", "color", "boton"]
	with control{
		var tokens = [], n = string_length(texto), i = 1, j, k, palabra = "", c, etiqueta, arg, cierre, botones = 0, abierto = false, v
		while i <= n{
			c = string_char_at(texto, i)
			if c = "/"{
				if string_char_at(texto, i + 1) = "/"{
					palabra += "/"
					i += 2
					continue
				}
				etiqueta = ""
				for(k = 0; k < array_length(etiquetas); k++)
					if string_copy(texto, i + 1, string_length(etiquetas[k])) = etiquetas[k]{
						etiqueta = etiquetas[k]
						break
					}
				arg = ""
				j = i + 1 + string_length(etiqueta)
				if etiqueta = "sprite_boton" or etiqueta = "sprite" or etiqueta = "color"{
					cierre = string_pos_ext("}", texto, j)
					if string_char_at(texto, j) = "{" and cierre > j{
						arg = string_copy(texto, j + 1, cierre - j - 1)
						j = cierre + 1
					}
					else
						etiqueta = ""
				}
				if etiqueta != ""{
					if palabra != ""{
						array_push(tokens, TEXTO_PALABRA, palabra)
						palabra = ""
					}
					if etiqueta = "color"{
						v = texto_color(arg)
						if is_undefined(v)
							show_debug_message($"texto_parsear: color desconocido {arg}")
						else
							array_push(tokens, TEXTO_COLOR, v)
					}
					else if etiqueta = "sprite" or etiqueta = "sprite_boton"{
						v = texto_sprites[? arg]
						if is_undefined(v)
							show_debug_message($"texto_parsear: sprite desconocido {arg}")
						else if etiqueta = "sprite"
							array_push(tokens, TEXTO_SPRITE, v)
						else if not abierto
							array_push(tokens, TEXTO_BOTON, botones++, TEXTO_SPRITE, v, TEXTO_FIN_BOTON, 0)
					}
					else if etiqueta = "boton" and not abierto{
						abierto = true
						array_push(tokens, TEXTO_BOTON, botones++)
					}
					else if etiqueta = "fin_boton" and abierto{
						abierto = false
						array_push(tokens, TEXTO_FIN_BOTON, 0)
					}
					i = j
					continue
				}
			}
			if c = " " or c = "\n"{
				if palabra != ""{
					array_push(tokens, TEXTO_PALABRA, palabra)
					palabra = ""
				}
				array_push(tokens, c = " " ? TEXTO_ESPACIO : TEXTO_SALTO, 0)
			}
			else
				palabra += c
			i++
		}
		if palabra != ""
			array_push(tokens, TEXTO_PALABRA, palabra)
		if abierto
			array_push(tokens, TEXTO_FIN_BOTON, 0)
		return {tokens : tokens, botones : botones}
	}
}
