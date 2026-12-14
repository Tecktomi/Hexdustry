function generar_mapa(_seed = random_get_seed(), instrucciones = array_create(0, array_create(6, 0))){
	with control{
		seed = _seed
		random_set_seed(seed)
		var size = array_length(instrucciones), multiplicador = xsize * ysize / 10000, resultado = true, i, instruccion, tipo, dat1, dat2, dat3, filtro, extra, a, b, j, k, aa, bb, pa, pb, c, bmod, src, len, random1, temp_bool, temp_real, temp_list, previo, lado, exito, encontrado, intento, valores, x1, x2, y1, y2, sx, sy, area, limite, requeridos, islas, validas, isla, cuenta, plan = gpu_planificar(instrucciones), olas = false, umbral, aux, dilatar
		for(i = 0; i < size; i++){
			if plan[i] >= 0{
				olas = gpu_bloque(instrucciones, i, plan[i])
				i = plan[i]
				continue
			}
			instruccion = instrucciones[i]
			tipo = instruccion[0]
			dat1 = instruccion[1]
			dat2 = instruccion[2]
			dat3 = instruccion[3]
			filtro = instruccion[4]
			extra = instruccion[5]
			if tipo = EDITOR_INSTRUCCION_CLEAR{
				if filtro = -1{
					ds_grid_clear(terreno, dat1)
					ds_grid_clear(ore, -1)
					ds_grid_clear(ore_amount, 0)
				}
				else
					for(a = 0; a < xsize; a++)
						for(b = 0; b < ysize; b++)
							if terreno[# a, b] = filtro
								terreno[# a, b] = dat1
			}
			else if tipo = EDITOR_INSTRUCCION_MANCHAS and filtro = -1{
				valores = [ds_grid_create(pincel_w[0], pincel_h[0]), ds_grid_create(pincel_w[1], pincel_h[1])]
				for(k = 0; k < 2; k++){
					ds_grid_copy(valores[k], pincel[k])
					ds_grid_multiply_region(valores[k], 0, 0, pincel_w[k] - 1, pincel_h[k] - 1, dat1)
				}
				repeat(ceil(dat3 * multiplicador)){
					a = irandom(xsize - 1)
					b = irandom(ysize - 1)
					repeat(dat2){
						k = b & 1
						sx = a + pincel_x[k]
						sy = b + pincel_y[k]
						x1 = max(0, sx)
						y1 = max(0, sy)
						x2 = min(xsize - 1, sx + pincel_w[k] - 1)
						y2 = min(ysize - 1, sy + pincel_h[k] - 1)
						ds_grid_multiply_grid_region(terreno, pincel_inverso[k], x1 - sx, y1 - sy, x2 - sx, y2 - sy, x1, y1)
						ds_grid_add_grid_region(terreno, valores[k], x1 - sx, y1 - sy, x2 - sx, y2 - sy, x1, y1)
						c = irandom(5)
						repeat(2){
							aa = a + DESFACE_A[b & 1, c]
							bb = b + DESFACE_B[b & 1, c]
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize{
								c = (c + 3) mod 6
								aa = a + DESFACE_A[b & 1, c]
								bb = b + DESFACE_B[b & 1, c]
							}
							a = aa
							b = bb
						}
					}
				}
				ds_grid_destroy(valores[0])
				ds_grid_destroy(valores[1])
			}
			else if tipo = EDITOR_INSTRUCCION_MANCHAS or tipo = EDITOR_INSTRUCCION_MENAS{
				repeat(ceil(dat3 * multiplicador)){
					a = irandom(xsize - 1)
					b = irandom(ysize - 1)
					repeat(dat2){
						src = GET_SIZE[b & 1, 0][2]
						len = array_length(src)
						for(j = 0; j < len;){
							aa = src[j++] + a
							bb = src[j++] + b
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or (filtro != -1 and terreno[# aa, bb] != filtro)
								continue
							if tipo = EDITOR_INSTRUCCION_MANCHAS
								terreno[# aa, bb] = dat1
							else if terreno_caminable[terreno[# aa, bb]]{
								if ore[# aa, bb] = dat1
									ds_grid_add(ore_amount, aa, bb, floor(random_range(0.3, 1) * ore_size[dat1]))
								else
									ds_grid_set(ore_amount, aa, bb, floor(random_range(0.3, 1) * ore_size[dat1]))
								ds_grid_set(ore, aa, bb, dat1)
								if extra and tag_ore_piedras[dat1] and tag_terreno_piedras[terreno[# aa, bb]]
									terreno[# aa, bb] = dat1 = ido_cobre ? idt_piedra_cuprica : idt_piedra_ferrica
							}
						}
						c = irandom(5)
						repeat(2){
							aa = a + DESFACE_A[b & 1, c]
							bb = b + DESFACE_B[b & 1, c]
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize{
								c = (c + 3) mod 6
								aa = a + DESFACE_A[b & 1, c]
								bb = b + DESFACE_B[b & 1, c]
							}
							a = aa
							b = bb
						}
					}
				}
			}
			else if tipo = EDITOR_INSTRUCCION_BORDES{
				temp_bool = usable_grid_bool
				ds_grid_clear(temp_bool, false)
				temp_list = []
				for(b = 0; b < ysize; b++){
					bmod = b & 1
					a = 0
					while a < xsize and ds_grid_value_exists(terreno, a, b, xsize - 1, b, dat1){
						a = ds_grid_value_x(terreno, a, b, xsize - 1, b, dat1)
						for(j = 0; j < 6; j++){
							aa = a + DESFACE_A[bmod, j]
							bb = b + DESFACE_B[bmod, j]
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or temp_bool[# aa, bb] or terreno[# aa, bb] = dat1 or (filtro != -1 and terreno[# aa, bb] != filtro)
								continue
							temp_bool[# aa, bb] = true
							array_push(temp_list, aa, bb)
						}
						a++
					}
				}
				for(j = array_length(temp_list) - 2; j >= 0; j -= 2)
					terreno[# temp_list[j], temp_list[j + 1]] = dat3
			}
			else if tipo = EDITOR_INSTRUCCION_RUIDO{
				if filtro = -1{
					for(a = 0; a < xsize; a++)
						for(b = 0; b < ysize; b++)
							if irandom(99) < dat3
								terreno[# a, b] = dat2
				}
				else
					for(b = 0; b < ysize; b++){
						a = 0
						while a < xsize and ds_grid_value_exists(terreno, a, b, xsize - 1, b, filtro){
							a = ds_grid_value_x(terreno, a, b, xsize - 1, b, filtro)
							if irandom(99) < dat3
								terreno[# a, b] = dat2
							a++
						}
					}
			}
			else if tipo = EDITOR_INSTRUCCION_PERLIN or tipo = EDITOR_INSTRUCCION_CONTORNO{
				random1 = tipo = EDITOR_INSTRUCCION_PERLIN ? hex_perlin(xsize, ysize, dat2) : hex_perlin(xsize, ysize, 0, true)
				umbral = ds_grid_get_max(random1, 0, 0, xsize - 1, ysize - 1) * dat3
				for(a = 0; a < xsize; a++)
					for(b = 0; b < ysize; b++)
						if random1[# a, b] * 100 < umbral and (filtro = -1 or terreno[# a, b] = filtro)
							terreno[# a, b] = dat1
				ds_grid_destroy(random1)
			}
			else if tipo = EDITOR_INSTRUCCION_SCCR
				small_connected_components_removal(dat1, dat2, dat3)
			else if tipo = EDITOR_INSTRUCCION_AUTOMATA{
				temp_bool = usable_grid_bool
				temp_real = usable_grid_real
				for(a = 0; a < xsize; a++)
					for(b = 0; b < ysize; b++)
						temp_bool[# a, b] = brandom() ? 1 : 0
				repeat(dat3){
					ds_grid_clear(temp_real, 0)
					for(b = 0; b < ysize; b++){
						bmod = b & 1
						for(j = 0; j < 6; j++){
							bb = b + DESFACE_B[bmod, j]
							if bb < 0 or bb >= ysize
								continue
							c = DESFACE_A[bmod, j]
							ds_grid_add_grid_region(temp_real, temp_bool, max(0, -c), b, xsize - 1 - max(0, c), b, max(0, c), bb)
						}
					}
					for(a = 0; a < xsize; a++)
						for(b = 0; b < ysize; b++)
							temp_bool[# a, b] = temp_real[# a, b] > dat2 ? 1 : 0
				}
				for(a = 0; a < xsize; a++)
					for(b = 0; b < ysize; b++)
						if temp_bool[# a, b] and (filtro = -1 or terreno[# a, b] = filtro)
							terreno[# a, b] = dat1
			}
			else if tipo = EDITOR_INSTRUCCION_CLEAR_RSS{
				if filtro = -1{
					ds_grid_clear(ore, -1)
					ds_grid_clear(ore_amount, 0)
				}
				else
					for(a = 0; a < xsize; a++)
						for(b = 0; b < ysize; b++)
							if terreno[# a, b] = filtro{
								ore[# a, b] = -1
								ore_amount[# a, b] = 0
							}
			}
			else if tipo = EDITOR_INSTRUCCION_RELLENAR{
				temp_list = []
				for(b = 0; b < ysize; b++){
					bmod = b & 1
					a = 0
					while a < xsize and ds_grid_value_exists(terreno, a, b, xsize - 1, b, dat1){
						a = ds_grid_value_x(terreno, a, b, xsize - 1, b, dat1)
						for(j = 0; j < 6; j++){
							aa = a + DESFACE_A[bmod, j]
							bb = b + DESFACE_B[bmod, j]
							if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and terreno[# aa, bb] != dat1 and terreno[# aa, bb] != dat2
								break
						}
						if j = 6
							array_push(temp_list, a, b)
						a++
					}
				}
				for(j = array_length(temp_list) - 2; j >= 0; j -= 2)
					terreno[# temp_list[j], temp_list[j + 1]] = dat2
			}
			else if tipo = EDITOR_INSTRUCCION_APERTURA or tipo = EDITOR_INSTRUCCION_CIERRE{
				temp_bool = usable_grid_bool
				temp_real = usable_grid_real
				aux = ds_grid_create(xsize, ysize)
				ds_grid_clear(temp_bool, 0)
				for(b = 0; b < ysize; b++){
					a = 0
					while a < xsize and ds_grid_value_exists(terreno, a, b, xsize - 1, b, dat1){
						a = ds_grid_value_x(terreno, a, b, xsize - 1, b, dat1)
						temp_bool[# a, b] = 1
						a++
					}
				}
				for(k = 0; k < 2 * dat3; k++){
					dilatar = (k < dat3) = (tipo = EDITOR_INSTRUCCION_CIERRE)
					ds_grid_copy(aux, temp_bool)
					if not dilatar{
						ds_grid_multiply_region(aux, 0, 0, xsize - 1, ysize - 1, -1)
						ds_grid_add_region(aux, 0, 0, xsize - 1, ysize - 1, 1)
					}
					ds_grid_clear(temp_real, 0)
					for(b = 0; b < ysize; b++){
						bmod = b & 1
						for(j = 0; j < 6; j++){
							bb = b + DESFACE_B[bmod, j]
							if bb < 0 or bb >= ysize
								continue
							c = DESFACE_A[bmod, j]
							ds_grid_add_grid_region(temp_real, aux, max(0, -c), b, xsize - 1 - max(0, c), b, max(0, c), bb)
						}
					}
					for(a = 0; a < xsize; a++)
						for(b = 0; b < ysize; b++)
							if temp_real[# a, b] > 0
								temp_bool[# a, b] = dilatar ? 1 : 0
				}
				ds_grid_destroy(aux)
				for(a = 0; a < xsize; a++)
					for(b = 0; b < ysize; b++){
						if tipo = EDITOR_INSTRUCCION_APERTURA{
							if terreno[# a, b] = dat1 and temp_bool[# a, b] = 0
								terreno[# a, b] = dat2
						}
						else if temp_bool[# a, b] = 1 and (filtro = -1 or terreno[# a, b] = filtro)
							terreno[# a, b] = dat1
					}
			}
			else if tipo = EDITOR_INSTRUCCION_NUCLEO{
				exito = false
				temp_bool = usable_grid_bool
				temp_real = usable_grid_real
				limite = 2 * max(200, floor(xsize * ysize / 50))
				if extra > 0{
					requeridos = []
					for(j = 0; j < size; j++)
						if instrucciones[j][0] = EDITOR_INSTRUCCION_MENAS and array_contains(nucleo_ores, instrucciones[j][1]) and not array_contains(requeridos, instrucciones[j][1])
							array_push(requeridos, instrucciones[j][1])
					islas = indexar_islas(temp_real)
					validas = array_create(array_length(islas), true)
					for(j = 0; j < array_length(islas); j++)
						for(k = 0; k < array_length(requeridos); k++)
							if islas[j][requeridos[k]] < extra
								validas[j] = false
				}
				repeat(dat3){
					lado = irandom(3)
					if lado < 2{
						a = round((lado = 0 ? dat1 : 100 - dat1) * (xsize - 1) / 100)
						b = irandom_range(round(ysize / 5), round(4 * ysize / 5))
						x1 = round((lado = 0 ? 90 - dat2 : dat2) * (xsize - 1) / 100)
						x2 = round((lado = 0 ? 100 - dat2 : dat2 + 10) * (xsize - 1) / 100)
						y1 = round((ysize - 1) / 10)
						y2 = round(9 * (ysize - 1) / 10)
					}
					else{
						a = irandom_range(round(xsize / 5), round(4 * xsize / 5))
						b = round((lado = 2 ? dat1 : 100 - dat1) * (ysize - 1) / 100)
						x1 = round((xsize - 1) / 10)
						x2 = round(9 * (xsize - 1) / 10)
						y1 = round((lado = 2 ? 90 - dat2 : dat2) * (ysize - 1) / 100)
						y2 = round((lado = 2 ? 100 - dat2 : dat2 + 10) * (ysize - 1) / 100)
					}
					if extra > 0{
						temp_list = []
						if lado < 2{
							for(bb = round(ysize / 5); bb <= round(4 * ysize / 5); bb++)
								if temp_real[# a, bb] >= 0 and validas[temp_real[# a, bb]]
									array_push(temp_list, bb)
						}
						else
							for(aa = round(xsize / 5); aa <= round(4 * xsize / 5); aa++)
								if temp_real[# aa, b] >= 0 and validas[temp_real[# aa, b]]
									array_push(temp_list, aa)
						if array_length(temp_list) = 0
							continue
						if lado < 2
							b = temp_list[irandom(array_length(temp_list) - 1)]
						else
							a = temp_list[irandom(array_length(temp_list) - 1)]
						isla = temp_real[# a, b]
						cuenta = array_create(ore_max, 0)
						array_copy(cuenta, 0, islas[isla], 0, ore_max)
					}
					area = get_size(a, b, 0, 7)
					len = array_length(area)
					previo = array_create(len / 2, -1)
					for(j = 0; j < len; j += 2){
						aa = area[j]
						bb = area[j + 1]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
							continue
						previo[j / 2] = terreno[# aa, bb]
						if extra > 0 and temp_real[# aa, bb] = isla and ore[# aa, bb] >= 0
							cuenta[ore[# aa, bb]]--
						if not terreno_caminable[terreno[# aa, bb]]
							terreno[# aa, bb] = terreno_despejado[terreno[# aa, bb]]
					}
					if extra > 0{
						encontrado = true
						for(j = 0; j < array_length(requeridos); j++)
							if cuenta[requeridos[j]] < extra
								encontrado = false
						if encontrado
							for(intento = 0; intento < 20; intento++){
								spawn_x = irandom_range(x1, x2)
								spawn_y = irandom_range(y1, y2)
								if tag_agua[terreno[# spawn_x, spawn_y]]
									break
							}
					}
					else{
						sx = -1
						sy = -1
						for(intento = 0; intento < 20 and sx = -1; intento++){
							aa = irandom_range(x1, x2)
							bb = irandom_range(y1, y2)
							if not terreno_caminable[terreno[# aa, bb]]
								continue
							ds_grid_clear(temp_bool, false)
							temp_bool[# aa, bb] = true
							temp_list = [aa, bb]
							for(k = 0; k < array_length(temp_list) and array_length(temp_list) < limite; k += 2){
								bmod = temp_list[k + 1] & 1
								for(j = 0; j < 6; j++){
									pa = temp_list[k] + DESFACE_A[bmod, j]
									pb = temp_list[k + 1] + DESFACE_B[bmod, j]
									if pa < 0 or pb < 0 or pa >= xsize or pb >= ysize or temp_bool[# pa, pb] or not terreno_caminable[terreno[# pa, pb]]
										continue
									temp_bool[# pa, pb] = true
									array_push(temp_list, pa, pb)
								}
							}
							if array_length(temp_list) >= limite{
								sx = aa
								sy = bb
							}
						}
						encontrado = camino_existe(a, b, sx, sy, terreno_caminable, temp_bool)
						if encontrado{
							spawn_x = sx
							spawn_y = sy
						}
						else{
							temp_list = []
							for(bb = y1; bb <= y2; bb++)
								for(aa = x1; aa <= x2; aa++)
									if temp_bool[# aa, bb]
										array_push(temp_list, aa, bb)
							if array_length(temp_list) > 0{
								k = 2 * irandom(array_length(temp_list) / 2 - 1)
								spawn_x = temp_list[k]
								spawn_y = temp_list[k + 1]
								encontrado = true
							}
						}
					}
					if encontrado{
						preparar_nucleo(a, b)
						exito = true
						break
					}
					for(j = 0; j < len; j += 2)
						if previo[j / 2] != -1
							terreno[# area[j], area[j + 1]] = previo[j / 2]
				}
				if not exito{
					seed = irandom(0x7FFFFFFF)
					resultado = false
				}
			}
		}
		if plan[size] = size
			olas = gpu_bloque(instrucciones, size, size)
		if not olas
			clear_olas()
		return resultado
	}
}