function ia_contorno(d, _tiles_usados, _hacia = undefined){
	with control{
		var _rss = ore_recurso[d.ore], _tam = edificio_size[id_taladro] - 1, _cadena = array_create(0, 0), _taladros = array_create(0, array_create(4, 0)), _ultimo = [0, 0], _ramas = array_create(0, array_create(0, 0)), _oa = 0, _ob = 0, a = 0, b = 0, c = array_create(0, 0), i = 0, j = 0, k = 0, m = 0, n = 0, p = 0, q = 0, r = {}, t = array_create(0, 0), v = 0, aa = 0, bb = 0
		var len = 0, _max = 0, _vivas = 2, _pasos = 0, _mejor = 0, w = 0, u = 0, ca = 0, cb = 0, _ok = false, _anillo = array_create(0, 0)
		var _tramos = array_create(0, array_create(4, 0)), _lados = array_create(0, {}), l = array_create(0, array_create(0, 0)), _huella = array_create(0, 0)
		#region Marcar yacimiento
			c = array_create(0, 0)
			ds_grid_clear(ia_grid_yacimiento, false)
			len = array_length(d.celdas)
			for(i = 0; i < len; i += 2)
				if ore[# d.celdas[i], d.celdas[i + 1]] = d.ore{
					ia_grid_yacimiento[# d.celdas[i], d.celdas[i + 1]] = true
					array_push(c, d.celdas[i], d.celdas[i + 1])
				}
			d.celdas = c
		#endregion
		#region Elegir la celda de salida
			a = 0
			b = 0
			ds_grid_clear(ia_grid_borde, 0)
			len = array_length(d.celdas)
			for(i = 0; i < len; i += 2)
				for(j = 0; j < 6; j++){
					aa = d.celdas[i] + DESFACE_A[d.celdas[i + 1] & 1, j]
					bb = d.celdas[i + 1] + DESFACE_B[d.celdas[i + 1] & 1, j]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ia_grid_borde[# aa, bb] != 0
						continue
					if ia_paso_libre(aa, bb, _rss, _tiles_usados){
						ia_grid_borde[# aa, bb] = IA_BORDE_LIBRE
						array_push(_anillo, aa, bb)
					}
					else
						ia_grid_borde[# aa, bb] = IA_BORDE_CERRADO
				}
			len = array_length(_anillo)
			for(i = 0; i < len; i += 2){
				if ia_grid_borde[# _anillo[i], _anillo[i + 1]] != IA_BORDE_LIBRE
					continue
				t = [_anillo[i], _anillo[i + 1]]
				ia_grid_borde[# t[0], t[1]] = IA_BORDE_VISTO
				v = infinity
				for(k = 0; k < array_length(t); k += 2){
					n = (is_undefined(_hacia) ? ia_grid_real[# t[k], t[k + 1]] : ia_distancia_celdas(t[k], t[k + 1], _hacia[0], _hacia[1])) * IA_DESEMPATE + t[k] + t[k + 1] * xsize
					if n < v{
						v = n
						a = t[k]
						b = t[k + 1]
					}
					for(j = 0; j < 6; j++){
						aa = t[k] + DESFACE_A[t[k + 1] & 1, j]
						bb = t[k + 1] + DESFACE_B[t[k + 1] & 1, j]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ia_grid_borde[# aa, bb] != IA_BORDE_LIBRE
							continue
						ia_grid_borde[# aa, bb] = IA_BORDE_VISTO
						array_push(t, aa, bb)
					}
				}
				n = array_length(t) div 2
				_max = max(_max, n)
				array_push(_tramos, [v, a, b, n])
			}
			if _max = 0
				return undefined
			array_sort(_tramos, ia_comparar)
			n = min(IA_CONTORNO_TRAMO, ceil(_max * IA_CONTORNO_PARTE))
			i = 0
			while _tramos[i][3] < n
				i++
			_oa = _tramos[i][1]
			_ob = _tramos[i][2]
		#endregion
		#region Rodear el yacimiento por los dos lados
			_lados = array_create(0, {giro : 0, celdas : array_create(0, 0), mano : 0, hueco : 0, vueltas : 0, fin : false})
			ds_grid_clear(ia_grid_contorno, 0)
			for(k = 0; k < 6; k++){
				aa = _oa + DESFACE_A[_ob & 1, k]
				bb = _ob + DESFACE_B[_ob & 1, k]
				if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and ia_grid_yacimiento[# aa, bb]
					break
			}
			for(q = 0; q < 2; q++){
				j = k
				repeat(6){
					i = (j + 7 - 2 * q) mod 6
					aa = _oa + DESFACE_A[_ob & 1, i]
					bb = _ob + DESFACE_B[_ob & 1, i]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or not ia_grid_yacimiento[# aa, bb]
						break
					j = i
				}
				_lados[q] = {giro : 1 - 2 * q, celdas : [_oa, _ob], mano : j, hueco : 0, vueltas : 0, fin : false}
			}
			while _vivas > 0 and _pasos++ < IA_CONTORNO_PASOS
				for(q = 0; q < 2; q++){
					r = _lados[q]
					if r.fin
						continue
					c = r.celdas
					k = array_length(c)
					a = c[k - 2]
					b = c[k - 1]
					_ok = false
					for(i = 1; i <= 6 and not _ok; i++){
						j = (r.mano + r.giro * i + 12) mod 6
						aa = a + DESFACE_A[b & 1, j]
						bb = b + DESFACE_B[b & 1, j]
						if not ia_paso_libre(aa, bb, _rss, _tiles_usados)
							continue
						_ok = true
						if aa = _oa and bb = _ob{
							if k > 6{
								r.fin = true
								break
							}
							p = 0
						}
						else{
							v = ia_grid_contorno[# aa, bb] * r.giro
							if v < 0{
								r.fin = true
								break
							}
							p = v - 1
						}
						if p >= 0{
							while array_length(c) > 2 * p + 2{
								bb = array_pop(c)
								aa = array_pop(c)
								ia_grid_contorno[# aa, bb] = 0
							}
							aa = c[2 * p]
							bb = c[2 * p + 1]
							if p = 0 and ++r.vueltas > IA_CONTORNO_VUELTAS
								r.fin = true
						}
						else{
							ia_grid_contorno[# aa, bb] = r.giro * (k div 2 + 1)
							array_push(c, aa, bb)
						}
						r.mano = (j - 2 * r.giro + 12) mod 6
						r.hueco = (ia_grid_borde[# aa, bb] > 0) ? 0 : r.hueco + 1
						if r.hueco > IA_CONTORNO_HUECO
							r.fin = true
					}
					if not _ok
						r.fin = true
					if r.fin
						_vivas--
				}
			ia_grid_contorno[# _oa, _ob] = 1
			_ramas = [_lados[0].celdas, _lados[1].celdas]
		#endregion
		n = max(array_length(_ramas[0]), array_length(_ramas[1]))
		for(m = 3; m >= (d.trazado ? 1 : 2); m--)
			for(i = 0; i < n; i += 2)
				for(q = 0; q < 2; q++){
					if i >= array_length(_ramas[q]) or (i = 0 and q = 1)
						continue
					while true{
						#region Encajar el mejor taladro
							a = _ramas[q][i]
							b = _ramas[q][i + 1]
							t = undefined
							l = ia_contactos_celda[b & 1]
							_mejor = -1
							len = array_length(l)
							for(k = 0; k < len; k++){
								aa = a + l[k][1]
								bb = b + l[k][2]
								if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
									continue
								_huella = GET_SIZE[bb & 1, l[k][3]][_tam]
								w = 0
								u = 0
								for(j = array_length(_huella) - 2; j >= 0; j -= 2){
									ca = aa + _huella[j]
									cb = bb + _huella[j + 1]
									if ca < 0 or cb < 0 or ca >= xsize or cb >= ysize or ia_grid_contorno[# ca, cb] != 0 or ia_grid_borde[# ca, cb] = IA_BORDE_TALADRO or (ia_bloqueo[# ca, cb] & (IA_SUELO_OBRA | IA_SUELO_AISLADO)) != 0 or _tiles_usados[# ca, cb]
										break
									if ia_grid_yacimiento[# ca, cb]{
										w++
										u += ore_amount[# ca, cb]
									}
									else if array_contains(nucleo_ores, ore[# ca, cb])
										break
								}
								if j >= 0 or w < m or (m = 1 and u < IA_TALADRO_RESTO)
									continue
								_huella = GET_ARROUND[bb & 1, l[k][3]][_tam]
								p = 0
								for(j = array_length(_huella) - 2; j >= 0; j -= 2){
									ca = aa + _huella[j]
									cb = bb + _huella[j + 1]
									if ca < 0 or cb < 0 or ca >= xsize or cb >= ysize
										continue
									if ia_grid_contorno[# ca, cb] != 0
										p++
									else if ia_grid_borde[# ca, cb] = IA_BORDE_TALADRO or not ia_grid_yacimiento[# ca, cb]
										p += 2
								}
								p = w * 100 + p * 4 + min(u, 400) / 100
								if p > _mejor and ia_vecinos_receptores(get_size(aa, bb, l[k][3], _tam + 1), _rss) >= 0{
									_mejor = p
									t = [l[k][3], aa, bb, 0]
								}
							}
						#endregion
						if is_undefined(t)
							break
						t[3] = (q = 0) ? i div 2 : -(i div 2)
						array_push(_taladros, t)
						ia_marcar_celdas(get_size(t[1], t[2], t[0], _tam + 1), ia_grid_borde, IA_BORDE_TALADRO)
						_huella = GET_ARROUND[t[2] & 1, t[0]][_tam]
						len = array_length(_huella)
						for(j = 0; j < len; j += 2){
							aa = t[1] + _huella[j]
							bb = t[2] + _huella[j + 1]
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
								continue
							k = ia_grid_contorno[# aa, bb]
							if k > 0
								_ultimo[0] = max(_ultimo[0], k - 1)
							else if k < 0
								_ultimo[1] = max(_ultimo[1], -k - 1)
						}
					}
				}
		if array_length(_taladros) = 0
			return undefined
		for(i = _ultimo[1]; i > 0; i--)
			array_push(_cadena, _ramas[1][2 * i], _ramas[1][2 * i + 1])
		for(i = 0; i <= _ultimo[0]; i++)
			array_push(_cadena, _ramas[0][2 * i], _ramas[0][2 * i + 1])
		len = array_length(_taladros)
		for(i = 0; i < len; i++)
			_taladros[i][3] += _ultimo[1]
		return {cadena : _cadena, cero : _ultimo[1], taladros : _taladros}
	}
}
