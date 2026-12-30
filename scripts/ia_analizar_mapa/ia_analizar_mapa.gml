function ia_analizar_mapa(){
	with control{
		var nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo], a = 0, b = 0, c = 0, d = 0, i = 0, j = 0, k = 0, m = 0, n = 0, o = 0, r = 0, t = 0, u = 0, v = 0, w = 0, ka = 0, kb = 0, na = 0, nb = 0
		var best = 0, bv = 0, cxs = 0, cys = 0, nx = 0, nn = 0, zt = 0, zx = 0, zy = 0, zd = 0, vv = 0, cia = -1, len = 0, len_2 = 0, iax = 0, iay = 0, ex = 0
		var ey = 0, eh = 0, bl = 0, orc = 0, qa = 0, qb = 0, b0 = 0, a0 = 0, l0 = 0, c1 = 0, c2 = 0, pq = -1, cost = 0, ok = 0, fin = 0, _libre = 0, _recurso = 0
		var _calle = 0, len_3 = 0, _seco = false, _cerca_nucleo = false, suelo = array_create(0, 0), cnt = array_create(0, array_create(0, 0))
		var th = array_create(0, 0), zc = array_create(0, 0), duenno = array_create(0, 0), lista = array_create(0, null_edificio), zona = array_create(0, 0)
		var zonas = array_create(0, null_zona), cuota = array_create(0, 0), objs = array_create(0, null_zona), usados = array_create(0, 0)
		var ecost = array_create(0, 0), ecel = array_create(0, array_create(0, 0)), ecel2 = array_create(0, array_create(0, 0)), enarbol = array_create(0, false)
		var ncarga = array_create(0, 0), nodo = array_create(0, false), padre = array_create(0, 0), padre_e = array_create(0, 0), cel = array_create(0, 0)
		var cel2 = array_create(0, 0), dist = array_create(0, 0), prev = array_create(0, 0), prev_e = array_create(0, 0), done = array_create(0, 0)
		var lados = array_create(0, 0), zcor = array_create(0, false), cand = array_create(0, 0), _indice = array_create(0, array_create(0, array_create(0, 0)))
		var _vecinos = array_create(0, 0), _veta = array_create(0, 0), e = null_edificio, g = null_zona, _receta = null_receta, _precio = array_create(0, 0), _cambia = true
		#region Clasificar los chunks
			n = chunk_xsize * chunk_ysize
			suelo = array_create(n, 0)
			cnt = array_create(n)
			th = [6, 6, 6, 6, 7, 3, 7, 3, 7]
			for(c = 0; c < n; c++)
				cnt[c] = array_create(9, 0)
			for(a = 0; a < xsize; a++)
				for(b = 0; b < ysize; b++){
					c = floor(a / CHUNK_WIDTH) + floor(b / CHUNK_HEIGHT) * chunk_xsize
					t = terreno[# a, b]
					if not terreno_pared[t] and not terreno_liquido[t]
						suelo[c]++
					o = ore[# a, b]
					if o = ido_cobre
						cnt[c][0]++
					else if o = ido_carbon
						cnt[c][1]++
					else if o = ido_hierro
						cnt[c][2]++
					else if o = ido_uranio
						cnt[c][3]++
					else if t = idt_bauxita
						cnt[c][4]++
					else if t = idt_petroleo
						cnt[c][5]++
					else if t = idt_salar
						cnt[c][6]++
					else if t = idt_lava
						cnt[c][7]++
					else if t = idt_arena
						cnt[c][8]++
				}
			for(c = 0; c < n; c++){
				m = 0
				best = -1
				bv = 0
				for(k = 0; k < 9; k++)
					if cnt[c][k] >= th[k]{
						m |= 1 << k
						if cnt[c][k] / th[k] > bv{
							bv = cnt[c][k] / th[k]
							best = k
						}
					}
				if best < 0 and suelo[c] < 24
					best = -2
				ia_chunk_rss[# c mod chunk_xsize, c div chunk_xsize] = (best = -2) ? -1 : m
				ia_chunk_tipo[# c mod chunk_xsize, c div chunk_xsize] = best
			}
		#endregion
		#region Trazar calles entre los yacimientos
			cxs = chunk_xsize
			cys = chunk_ysize
			nx = cxs + 1
			nn = nx * (cys + 1)
			n = cxs * cys
			duenno = array_create(n, 0)
			lista = edificios_index[id_nucleo]
			ds_grid_clear(ia_calle, false)
			len = array_length(lista)
			for(i = 0; i < len; i++){
				e = lista[i]
				len_2 = array_length(e.coordenadas)
				for(j = 0; j < len_2; j += 2){
					c = floor(e.coordenadas[j] / CHUNK_WIDTH) + floor(e.coordenadas[j + 1] / CHUNK_HEIGHT) * cxs
					duenno[c] = (e.jugador = JUGADOR_IA) ? 1 : 2
					if e.jugador = JUGADOR_IA
						cia = c
				}
			}
			if cia >= 0{
				iax = (cia mod cxs + 0.5) * 192
				iay = (cia div cxs + 0.5) * 168
				zona = array_create(n, -1)
				cuota = [3, 3, 3, 0, 0, 0, 0, 0, 2]
				for(c = 0; c < n; c++){
					zt = ia_chunk_tipo[# c mod cxs, c div cxs]
					if zt < 0 or zona[c] >= 0 or duenno[c] != 0 or cuota[zt] = 0
						continue
					zc = [c]
					zona[c] = array_length(zonas)
					zd = infinity
					for(k = 0; k < array_length(zc); k++){
						u = zc[k]
						zx = u mod cxs
						zy = u div cxs
						zd = min(zd, point_distance((zx + 0.5) * 192, (zy + 0.5) * 168, iax, iay))
						_vecinos = [zx - 1, zy, zx + 1, zy, zx, zy - 1, zx, zy + 1]
						for(i = 0; i < 8; i += 2)
							if _vecinos[i] >= 0 and _vecinos[i + 1] >= 0 and _vecinos[i] < cxs and _vecinos[i + 1] < cys{
								vv = _vecinos[i] + _vecinos[i + 1] * cxs
								if zona[vv] < 0 and ia_chunk_tipo[# _vecinos[i], _vecinos[i + 1]] = zt and duenno[vv] = 0{
									zona[vv] = zona[c]
									array_push(zc, vv)
								}
							}
					}
					array_push(zonas, {t : zt, c : zc, d : zd, fin : -1})
				}
				array_sort(zonas, function(p, q){
					return p.d = q.d ? p.c[0] - q.c[0] : sign(p.d - q.d)
				})
				usados = array_create(9, 0)
				len = array_length(zonas)
				for(k = 0; k < len; k++)
					if usados[zonas[k].t] < cuota[zonas[k].t]{
						usados[zonas[k].t]++
						array_push(objs, zonas[k])
					}
				ecost = array_create(2 * nn, -1)
				ecel = array_create(2 * nn)
				ecel2 = array_create(2 * nn)
				enarbol = array_create(2 * nn, false)
				ncarga = array_create(2 * nn, 0)
				nodo = array_create(nn, false)
				padre = array_create(nn, -1)
				padre_e = array_create(nn, -1)
				for(ey = 0; ey <= cys; ey++)
					for(ex = 0; ex <= cxs; ex++)
						for(eh = 0; eh < 2; eh++){
							if (eh = 0 and ex = cxs) or (eh = 1 and ey = cys)
								continue
							cel = array_create(0, 0)
							cel2 = array_create(0, 0)
							if eh = 0{
								b0 = min(ey * CHUNK_HEIGHT, ysize - 2)
								l0 = (ey > 0) ? b0 - 2 : b0 + 2
								len = min((ex + 1) * CHUNK_WIDTH, xsize)
								for(qa = ex * CHUNK_WIDTH; qa < len; qa++){
									array_push(cel, qa, b0, qa, b0 + 1)
									array_push(cel2, qa, l0, qa, l0 + 1)
								}
								c1 = (ey > 0) ? ex + (ey - 1) * cxs : -1
								c2 = (ey < cys) ? ex + ey * cxs : -1
							}
							else{
								a0 = min(ex * CHUNK_WIDTH, xsize - 1)
								l0 = (ex > 0) ? a0 - 1 : a0
								len = min((ey + 1) * CHUNK_HEIGHT, ysize)
								for(qb = ey * CHUNK_HEIGHT; qb < len; qb += 2){
									array_push(cel, a0, qb)
									if qb + 1 < ysize
										array_push(cel2, l0, qb + 1)
								}
								c1 = (ex > 0) ? ex - 1 + ey * cxs : -1
								c2 = (ex < cxs) ? ex + ey * cxs : -1
							}
							bl = 0
							orc = 0
							len = array_length(cel)
							for(i = 0; i < len; i += 2){
								t = terreno[# cel[i], cel[i + 1]]
								if terreno_pared[t] or terreno_liquido[t]
									bl++
								if ore[# cel[i], cel[i + 1]] >= 0 or (terreno_recurso_bool[t] and t != idt_arena and t != idt_piedra)
									orc++
							}
							k = 2 * (ex + ey * nx) + eh
							ecel[k] = cel
							ecel2[k] = cel2
							if (c1 >= 0 and duenno[c1] = 2) or (c2 >= 0 and duenno[c2] = 2)
								continue
							ecost[k] = array_length(cel) / 8 + ((bl > 0) ? 4 : 0) + 0.25 * orc
						}
				for(c = 0; c < n; c++)
					if duenno[c] = 1{
						zx = c mod cxs
						zy = c div cxs
						nodo[zx + zy * nx] = true
						nodo[zx + 1 + zy * nx] = true
						nodo[zx + (zy + 1) * nx] = true
						nodo[zx + 1 + (zy + 1) * nx] = true
					}
				pq = ds_priority_create()
				dist = array_create(nn)
				prev = array_create(nn)
				prev_e = array_create(nn)
				done = array_create(nn)
				len = array_length(objs)
				for(k = 0; k < len; k++){
					g = objs[k]
					ok = -1
					zcor = array_create(nn, false)
					len_2 = array_length(g.c)
					for(j = 0; j < len_2; j++){
						lados = ia_calle_lados(g.c[j])
						for(i = 0; i < 4; i++){
							if enarbol[lados[i]]
								ok = lados[i]
							zcor[lados[i] div 2] = true
							zcor[ia_calle_otro(lados[i], lados[i] div 2)] = true
						}
					}
					if ok >= 0{
						g.fin = ok div 2
						continue
					}
					ds_priority_clear(pq)
					for(c = 0; c < nn; c++){
						dist[c] = infinity
						prev[c] = -1
						prev_e[c] = -1
						done[c] = false
						if nodo[c]{
							dist[c] = 0
							ds_priority_add(pq, c, c / IA_DESEMPATE)
						}
					}
					w = -1
					while not ds_priority_empty(pq){
						u = ds_priority_delete_min(pq)
						if done[u]
							continue
						done[u] = true
						if zcor[u]{
							w = u
							break
						}
						zx = u mod nx
						zy = u div nx
						cand = [2 * u, u + 1, zx < cxs, 2 * (u - 1), u - 1, zx > 0, 2 * u + 1, u + nx, zy < cys, 2 * (u - nx) + 1, u - nx, zy > 0]
						for(i = 0; i < 12; i += 3){
							if not cand[i + 2] or ecost[cand[i]] < 0
								continue
							v = cand[i + 1]
							cost = enarbol[cand[i]] ? 0 : ecost[cand[i]]
							if dist[u] + cost < dist[v]{
								dist[v] = dist[u] + cost
								prev[v] = u
								prev_e[v] = cand[i]
								ds_priority_add(pq, v, dist[v] + v / IA_DESEMPATE)
							}
						}
					}
					if w < 0
						continue
					fin = w
					best = -1
					len_2 = array_length(g.c)
					for(j = 0; j < len_2 and best < 0; j++){
						lados = ia_calle_lados(g.c[j])
						for(i = 0; i < 4; i++)
							if (lados[i] div 2 = w or ia_calle_otro(lados[i], lados[i] div 2) = w) and ecost[lados[i]] >= 0 and (best < 0 or ecost[lados[i]] < ecost[best])
								best = lados[i]
					}
					while w >= 0 and not nodo[w]{
						nodo[w] = true
						padre[w] = prev[w]
						padre_e[w] = prev_e[w]
						w = prev[w]
					}
					g.fin = fin
					if best >= 0 and not enarbol[best]{
						v = ia_calle_otro(best, fin)
						if not nodo[v]{
							nodo[v] = true
							padre[v] = fin
							padre_e[v] = best
							g.fin = v
						}
						else
							enarbol[best] = true
					}
					for(c = 0; c < nn; c++)
						if nodo[c] and padre_e[c] >= 0
							enarbol[padre_e[c]] = true
				}
				ds_priority_destroy(pq)
				len = array_length(objs)
				for(k = 0; k < len; k++){
					w = objs[k].fin
					while w >= 0 and padre_e[w] >= 0{
						ncarga[padre_e[w]]++
						w = padre[w]
					}
				}
				for(k = 0; k < 2 * nn; k++)
					if enarbol[k]{
						cel = (ncarga[k] >= IA_CALLE_CARGA) ? array_concat(ecel[k], ecel2[k]) : ecel[k]
						len = array_length(cel)
						for(i = 0; i < len; i += 2)
							if cel[i] >= 0 and cel[i + 1] >= 0 and cel[i] < xsize and cel[i + 1] < ysize{
								t = terreno[# cel[i], cel[i + 1]]
								if not terreno_pared[t] and not terreno_liquido[t]
									ia_calle[# cel[i], cel[i + 1]] = true
							}
					}
			}
		#endregion
		#region Puntuar los chunks
			ds_grid_clear(ia_puntos_industria, -infinity)
			ds_grid_clear(ia_puntos_extraccion, 0)
			if array_length(nucleo) > 0{
				na = floor(nucleo[0].a / CHUNK_WIDTH)
				nb = floor(nucleo[0].b / CHUNK_HEIGHT)
				for(ka = 0; ka < chunk_xsize; ka++)
					for(kb = 0; kb < chunk_ysize; kb++){
						a = ka * CHUNK_WIDTH
						b = kb * CHUNK_HEIGHT
						c = min(a + CHUNK_WIDTH, xsize) - 1
						d = min(b + CHUNK_HEIGHT, ysize) - 1
						_calle = 0
						if ds_grid_get_max(ia_calle, max(0, a - 1), max(0, b - 2), min(xsize - 1, c + 1), min(ysize - 1, d + 2)) > 0
							_calle = 1
						else if ds_grid_get_max(ia_calle, max(0, a - CHUNK_WIDTH), max(0, b - CHUNK_HEIGHT), min(xsize - 1, c + CHUNK_WIDTH), min(ysize - 1, d + CHUNK_HEIGHT)) > 0
							_calle = 0.5
						t = ds_grid_get_sum(ia_calle, a, b, c, d)
						_cerca_nucleo = (max(abs(ka - na), abs(kb - nb)) <= 1)
						ia_puntos_extraccion[# ka, kb] = IA_EXTRAE_CALLE * _calle - IA_EXTRAE_CALLE_DENTRO * t - IA_EXTRAE_NUCLEO * _cerca_nucleo
						if ia_chunk_rss[# ka, kb] < 0 or c - a + 1 < CHUNK_WIDTH or d - b + 1 < CHUNK_HEIGHT
							continue
						v = IA_INDUSTRIA_CALLE * _calle - IA_INDUSTRIA_CALLE_DENTRO * t - IA_INDUSTRIA_NUCLEO * _cerca_nucleo
						_libre = 0
						_recurso = 0
						for(i = a; i <= c; i++)
							for(j = b; j <= d; j++){
								t = terreno[# i, j]
								if not terreno_pared[t] and not terreno_liquido[t]
									_libre++
								if ore[# i, j] >= 0 or (terreno_recurso_bool[t] and t != idt_arena and t != idt_piedra)
									_recurso++
							}
						ia_puntos_industria[# ka, kb] = v + (IA_INDUSTRIA_LIBRE * _libre - IA_INDUSTRIA_RECURSO * _recurso) / (CHUNK_WIDTH * CHUNK_HEIGHT) - IA_INDUSTRIA_LEJOS * ia_distancia_celdas(a + CHUNK_WIDTH div 2, b + CHUNK_HEIGHT div 2, nucleo[0].a, nucleo[0].b)
					}
			}
		#endregion
		#region Medir el suelo
			for(b = 0; b < ysize; b++)
				for(a = 0; a < xsize; a++){
					t = terreno[# a, b]
					v = is_infinity(ia_grid_real[# a, b]) ? IA_SUELO_AISLADO : 0
					if terreno_pared[t]
						v += IA_SUELO_PARED
					else if terreno_liquido[t]
						v += IA_SUELO_LIQUIDO
					else if t = idt_hielo
						v += IA_SUELO_HIELO
					if ia_reservado[# a, b]
						v += IA_SUELO_RESERVA
					if ia_calle[# a, b]
						v += IA_SUELO_CALLE
					ia_suelo[# a, b] = v
				}
		#endregion
		#region Medir las vetas
			_indice = array_create(rss_max)
			ia_orillas = array_create(liquido_max)
			for(r = 0; r < liquido_max; r++)
				ia_orillas[r] = array_create(0, array_create(3, 0))
			for(r = 0; r < rss_max; r++){
				ia_vetas[r] = array_create(0, array_create(3, 0))
				ia_veta_agua[r] = false
				_indice[r] = array_create(chunk_xsize * chunk_ysize, undefined)
			}
			for(a = 0; a < xsize; a++)
				for(b = 0; b < ysize; b++){
					d = ia_grid_real[# a, b]
					if is_infinity(d)
						continue
					if ia_grid_petroleo[# a, b] = 1 and d < IA_PUENTE_DISTANCIA
						array_push(ia_orillas[idl_petroleo], [d, a, b])
					if ore[# a, b] >= 0
						r = ore_recurso[ore[# a, b]]
					else{
						t = terreno[# a, b]
						if not terreno_recurso_bool[t] or d >= IA_PUENTE_DISTANCIA
							continue
						r = terreno_recurso_id[t]
					}
					if not is_infinity(ia_grid_agua[# a, b]) or not is_infinity(ia_grid_salada[# a, b])
						ia_veta_agua[r] = true
					k = (a div CHUNK_WIDTH) * chunk_ysize + b div CHUNK_HEIGHT
					_veta = _indice[r][k]
					if is_undefined(_veta){
						_veta = [d, a - a mod CHUNK_WIDTH, b - b mod CHUNK_HEIGHT]
						_indice[r][k] = _veta
						array_push(ia_vetas[r], _veta)
					}
					else if d < _veta[0]
						_veta[@ 0] = d
				}
			array_sort(ia_orillas[idl_petroleo], ia_comparar)
			ia_hay_deposito = array_length(ia_orillas[idl_petroleo]) > 0
		#endregion
		#region Zonas de extracción que se reservan
			ia_chunks_zona = array_create(0, array_create(5, 0))
			if array_length(nucleo) > 0{
				na = nucleo[0].a div CHUNK_WIDTH
				nb = nucleo[0].b div CHUNK_HEIGHT
				for(ka = 0; ka < chunk_xsize; ka++)
					for(kb = 0; kb < chunk_ysize; kb++)
						if (ia_chunk_rss[# ka, kb] & ~IA_ZONA_ARENA) > 0 and (abs(ka - na) > 1 or abs(kb - nb) > 1)
							array_push(ia_chunks_zona, [ia_chunk_rss[# ka, kb], ka * CHUNK_WIDTH, kb * CHUNK_HEIGHT, min(xsize, (ka + 1) * CHUNK_WIDTH) - 1, min(ysize, (kb + 1) * CHUNK_HEIGHT) - 1])
			}
		#endregion
		#region Recetas posibles en este mapa
			_seco = array_length(nucleo) > 0 and ia_grid_dulce[# nucleo[0].a, nucleo[0].b] > ia_grid_salada[# nucleo[0].a, nucleo[0].b] + IA_AGUA_VENTAJA
			ia_desalar = false
			len = array_length(ia_recetas)
			for(i = 0; i < len; i++){
				_receta = ia_recetas[i]
				_receta.posible = (_receta.liquido < 0 or array_length(_receta.entradas) > 0 or ia_hay_deposito)
				len_2 = array_length(_receta.entradas)
				for(j = 0; j < len_2 and _receta.posible; j++){
					_receta.posible = false
					len_3 = array_length(_receta.entradas[j])
					for(k = 0; k < len_3 and not _receta.posible; k++)
						_receta.posible = ia_fuente_posible(_receta.entradas[j][k], _receta.liquido = idl_agua)
				}
				if _receta.posible and _receta.liquido = idl_acido
					_receta.posible = ia_fuente_posible(idr_azufre, false)
				if _receta.posible and _receta.fabrica >= 0 and _receta.ore >= 0
					_receta.posible = array_length(ia_vetas[_receta.rss]) > 0
			}
			#region Descartar las que cuestan algo imposible
				while _cambia{
					_cambia = false
					for(i = 0; i < len; i++){
						_receta = ia_recetas[i]
						if not _receta.posible or _receta.fabrica < 0
							continue
						_precio = edificio_precio_id[_receta.fabrica]
						for(j = array_length(_receta.entradas) - 1; j >= 0; j--)
							if array_length(_receta.entradas[j]) = 1{
								_precio = array_concat(_precio, _receta.entradas[j])
								k = ia_subproducto[_receta.entradas[j][0]]
								if k >= 0
									_precio = array_concat(_precio, edificio_precio_id[k])
							}
						for(j = array_length(_precio) - 1; j >= 0 and _receta.posible; j--)
							for(k = 0; k < len and _receta.posible; k++)
								_receta.posible = (ia_recetas[k].rss != _precio[j] or ia_recetas[k].posible)
						_cambia = _cambia or not _receta.posible
					}
				}
			#endregion
			for(i = 0; i < len and not ia_desalar; i++)
				ia_desalar = (_seco and ia_recetas[i].posible and array_length(ia_recetas[i].saladas) > 0)
			ia_mulas_posibles = true
			for(i = array_length(ia_para_mulas) - 1; i >= 0; i--)
				ia_mulas_posibles = ia_mulas_posibles and ia_receta(ia_para_mulas[i]).posible
			#region Ver si puede llegar al misil nuclear
				ia_nuclear = permitir_nuclear
				_precio = [idr_uranio_bruto, idr_electronicos, idr_aluminio]
				for(i = array_length(_precio) - 1; i >= 0; i--)
					ia_nuclear = ia_nuclear and ia_receta(_precio[i]).posible
				ia_obligatorios = ia_nuclear ? array_concat(ia_metas, ia_metas_nucleares) : ia_metas
				ia_subproducto[idr_uranio_bruto] = ia_nuclear ? id_taladro_de_explosion : -1
				ia_subproducto[idr_uranio_enriquecido] = ia_nuclear ? id_refineria_de_metales : -1
			#endregion
		#endregion
	}
}
