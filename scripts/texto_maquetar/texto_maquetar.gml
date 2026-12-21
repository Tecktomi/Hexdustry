function texto_maquetar(p, ancho){
	with control{
		var tokens = p.tokens, h = string_height("M"), lh = h + TEXTO_PAD, esp = string_width(" "), cmds = [], rects = array_create(p.botones), cx = 0, cy = 0, color = -1, boton = -1, abierto = false, x1 = 0, x2 = 0, espacios = 0, fusionable = false, ancho_max = 0, i, tipo, v, w, px
		for(i = 0; i < p.botones; i++)
			rects[i] = []
		if ancho <= 0
			ancho = infinity
		for(i = 0; i < array_length(tokens); i += 2){
			tipo = tokens[i]
			v = tokens[i + 1]
			if tipo = TEXTO_ESPACIO
				espacios++
			else if tipo = TEXTO_COLOR{
				color = v
				fusionable = false
			}
			else if tipo = TEXTO_BOTON{
				boton = v
				fusionable = false
			}
			else if tipo = TEXTO_FIN_BOTON{
				if abierto{
					array_push(rects[boton], x1, cy + 1, x2 + TEXTO_PAD, cy + lh - 1)
					cx = x2 + TEXTO_PAD
					ancho_max = max(ancho_max, cx)
				}
				abierto = false
				boton = -1
				fusionable = false
			}
			else if tipo = TEXTO_SALTO{
				if abierto
					array_push(rects[boton], x1, cy + 1, x2 + TEXTO_PAD, cy + lh - 1)
				abierto = false
				cy += lh
				cx = 0
				espacios = 0
				fusionable = false
			}
			else{
				w = tipo = TEXTO_PALABRA ? string_width(v) : h
				px = cx + espacios * esp + (boton >= 0 and not abierto ? TEXTO_PAD : 0)
				if px + w + (boton >= 0 ? TEXTO_PAD : 0) > ancho and cx > 0{
					if abierto
						array_push(rects[boton], x1, cy + 1, x2 + TEXTO_PAD, cy + lh - 1)
					abierto = false
					cy += lh
					fusionable = false
					px = boton >= 0 ? TEXTO_PAD : 0
				}
				if boton >= 0 and not abierto{
					abierto = true
					x1 = px - TEXTO_PAD
				}
				if tipo = TEXTO_PALABRA and fusionable
					cmds[array_length(cmds) - 3] += string_repeat(" ", espacios) + v
				else
					array_push(cmds, tipo = TEXTO_PALABRA ? 0 : 1, px, cy + TEXTO_PAD / 2, v, color, boton)
				fusionable = (tipo = TEXTO_PALABRA)
				cx = px + w
				x2 = cx
				espacios = 0
				ancho_max = max(ancho_max, cx)
			}
		}
		return {cmds : cmds, rects : rects, alto : array_length(tokens) > 0 ? cy + lh : 0, ancho : ancho_max, h : h}
	}
}
