function texto_maquetar(p, ancho, halign = fa_left, valign = fa_top){
	with control{
		var tokens = p.tokens, h = string_height("M"), margen = p.botones > 0 ? TEXTO_PAD : 0, lh = h + margen, esp = string_width(" "), cmds = array_create(0, 0), rects = array_create(p.botones), fondos = array_create(p.botones, true), anchos = [0], linea = 0, cx = 0, cy = 0, color = -1, boton = -1, pad = 0, abierto = false, x1 = 0, x2 = 0, espacios = 0, fusionable = false, ancho_max = 0, alto = 0, filas = array_create(0, 0), escala = 0, dx = 0, dy = 0, i = 0, j = 0, k = 0, r = array_create(0, 0), tipo = 0, v = "", w = 0, px = 0, largo = 0, izq = 0, der = 0, piezas = array_create(0, "")
		var len = 0, len_2 = 0
		for(i = 0; i < p.botones; i++)
			rects[i] = array_create(0, 0)
		if ancho <= 0
			ancho = infinity
		len = array_length(tokens)
		for(i = 0; i < len; i += 2){
			tipo = tokens[i]
			v = tokens[i + 1]
			if tipo = TEXTO_COLOR{
				color = v
				fusionable = false
			}
			else if tipo = TEXTO_BOTON or tipo = TEXTO_ENLACE{
				boton = v
				fondos[boton] = (tipo = TEXTO_BOTON)
				pad = fondos[boton] ? TEXTO_PAD : 0
				fusionable = false
			}
			else if tipo = TEXTO_FIN_BOTON{
				if abierto{
					cx = x2 + pad
					array_push(rects[boton], x1, cy + 1, cx, cy + lh - 1)
					anchos[linea] = cx
				}
				abierto = false
				boton = -1
				pad = 0
				fusionable = false
			}
			else if tipo = TEXTO_SALTO{
				if abierto{
					array_push(rects[boton], x1, cy + 1, x2 + pad, cy + lh - 1)
					anchos[linea] = x2 + pad
				}
				abierto = false
				cy += lh
				anchos[++linea] = 0
				cx = 0
				espacios = 0
				fusionable = false
			}
			else{
				der = 0
				w = h
				if tipo = TEXTO_PALABRA{
					largo = string_length(v)
					izq = 0
					while izq < largo and string_char_at(v, izq + 1) = " "
						izq++
					espacios += izq
					if izq = largo
						continue
					while string_char_at(v, largo - der) = " "
						der++
					if izq + der > 0
						v = string_copy(v, izq + 1, largo - izq - der)
					w = string_width(v)
				}
				piezas = (tipo = TEXTO_PALABRA and cx + espacios * esp + (abierto ? pad : 2 * pad) + w > ancho) ? string_split(v, " ") : [v]
				len_2 = array_length(piezas)
				for(k = 0; k < len_2; k++){
					if k > 0
						espacios++
					v = piezas[k]
					if tipo = TEXTO_PALABRA{
						if v = ""
							continue
						if array_length(piezas) > 1
							w = string_width(v)
					}
					px = cx + espacios * esp + (abierto ? 0 : pad)
					if px + w + pad > ancho and cx > 0{
						if abierto{
							array_push(rects[boton], x1, cy + 1, x2 + pad, cy + lh - 1)
							anchos[linea] = x2 + pad
						}
						abierto = false
						cy += lh
						anchos[++linea] = 0
						fusionable = false
						px = pad
					}
					if boton >= 0 and not abierto{
						abierto = true
						x1 = px - pad
					}
					if tipo = TEXTO_PALABRA and fusionable
						cmds[array_length(cmds) - 2] += string_repeat(" ", espacios) + v
					else{
						array_push(filas, linea)
						if tipo = TEXTO_PALABRA
							array_push(cmds, 0, px, cy + margen / 2, v, color)
						else{
							escala = min(1, h / max(sprite_get_bbox_right(v) - sprite_get_bbox_left(v) + 1, sprite_get_bbox_bottom(v) - sprite_get_bbox_top(v) + 1))
							array_push(cmds, escala, px + h / 2 + escala * (sprite_get_xoffset(v) - (sprite_get_bbox_left(v) + sprite_get_bbox_right(v) + 1) / 2), cy + margen / 2 + h / 2 + escala * (sprite_get_yoffset(v) - (sprite_get_bbox_top(v) + sprite_get_bbox_bottom(v) + 1) / 2), v, color)
						}
					}
					fusionable = (tipo = TEXTO_PALABRA)
					cx = px + w
					x2 = cx
					espacios = 0
					anchos[linea] = cx
				}
				espacios = der
			}
		}
		for(i = 0; i <= linea; i++){
			ancho_max = max(ancho_max, anchos[i])
			anchos[i] = halign = fa_left ? 0 : -round(halign = fa_center ? anchos[i] / 2 : anchos[i])
		}
		alto = array_length(tokens) > 0 ? cy + lh : 0
		dy = valign = fa_top ? 0 : -round(valign = fa_middle ? alto / 2 : alto)
		if halign != fa_left or valign != fa_top{
			len = array_length(cmds)
			for(i = 0; i < len; i += 5){
				cmds[i + 1] += anchos[filas[i div 5]]
				cmds[i + 2] += dy
			}
			for(i = 0; i < p.botones; i++){
				r = rects[i]
				len = array_length(r)
				for(j = 0; j < len; j += 4){
					dx = anchos[r[j + 1] div lh]
					r[j] += dx
					r[j + 1] += dy
					r[j + 2] += dx
					r[j + 3] += dy
				}
			}
		}
		return {cmds : cmds, rects : rects, fondos : fondos, alto : alto, ancho : ancho_max, fin : dy + alto}
	}
}
