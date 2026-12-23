function ia_evaluar_anclas(_anclas, _obra, _tiles_usados){
	with control{
		var _cands = [], _plantillas = _obra.plantillas, f = _obra.xy, i, j, k, a, b, m, n, p, q, r, v, w, aa, bb, oa, ob, _x, _y, _inv, _saltar, _grupo, _libre
		array_sort(_anclas, ia_comparar)
		for(i = 0; i < array_length(_anclas); i++){
			v = _anclas[i][0]
			a = _anclas[i][1]
			b = _anclas[i][2]
			m = _anclas[i][3]
			if array_length(_cands) >= IA_PLANTILLA_INTENTOS and v >= _cands[IA_PLANTILLA_INTENTOS - 1][0]
				break
			_saltar = false
			for(k = array_length(_cands) - 1; k >= 0 and not _saltar; k--)
				_saltar = _cands[k][0] <= v and ia_distancia_celdas(a, b, _cands[k][2], _cands[k][3]) < IA_PLANTILLA_SEPARACION - 2
			if _saltar
				continue
			_grupo = -1
			_libre = false
			for(j = array_length(_plantillas) - 1; j >= 0; j--){
				p = _plantillas[j]
				if p.horno[1] != m
					continue
				oa = a - p.horno[2] - ((b - p.horno[3]) & p.horno[3] & 1)
				ob = b - p.horno[3]
				r = ob & 1
				if p.grupo != _grupo{
					_grupo = p.grupo
					#region Comprobar que la huella está libre
						_libre = (oa >= p.caja[0] and ob >= p.caja[1] and oa < xsize - p.caja[2] and ob < ysize - p.caja[3])
						q = p.solido[r]
						for(k = array_length(q) - 2; k >= 0 and _libre; k -= 2)
							_libre = ia_bloqueo[# oa + q[k], ob + q[k + 1]] = 0 and not _tiles_usados[# oa + q[k], ob + q[k + 1]]
						q = p.borde[r]
						for(k = array_length(q) - 2; k >= 0 and _libre; k -= 2)
							_libre = ia_bloqueo[# oa + q[k], ob + q[k + 1]] < IA_SUELO_OCUPADO and not _tiles_usados[# oa + q[k], ob + q[k + 1]]
					#endregion
				}
				if not _libre
					continue
				#region Evaluar la plantilla
					q = p.puntos[r]
					aa = oa + p.fin[r][0]
					bb = ob + p.fin[r][1]
					_x = pre_abtox[# oa + 1, ob + 1]
					_y = pre_abtoy[# oa + 1, ob + 1]
					v = 0
					w = 0
					if array_length(q) = 4{
						v = (point_distance(f[0], f[1], _x + q[0], _y + q[1]) + point_distance(f[2], f[3], _x + q[2], _y + q[3])) / TILE_HEIGHT
						w = (point_distance(f[0], f[1], _x + q[2], _y + q[3]) + point_distance(f[2], f[3], _x + q[0], _y + q[1])) / TILE_HEIGHT
					}
					else if array_length(q) = 2{
						v = point_distance(f[0], f[1], _x + q[0], _y + q[1]) / TILE_HEIGHT
						w = v
					}
					_inv = (w < v)
					v = min(v, w) + (is_undefined(p.salida) ? ia_distancia_celdas(aa, bb, _obra.destino[0], _obra.destino[1]) : ia_grid_real[# aa, bb])
					if p.liquido >= 0
						v += IA_AGUA_PESO * ds_grid_get(ia_grid_liquido(p.liquido, not p.evaporar), aa, bb)
					n = array_length(_cands)
					if is_infinity(v) or (n >= IA_PLANTILLA_INTENTOS and v >= _cands[n - 1][0])
						continue
				#endregion
				#region Comprobar que hay paso para las cintas
					q = p.paso[r]
					for(k = array_length(q) - 2; k >= 0; k -= 2)
						if ia_bloqueo[# oa + q[k], ob + q[k + 1]] >= IA_SUELO_JUNTO or _tiles_usados[# oa + q[k], ob + q[k + 1]]
							break
					if k >= 0
						continue
				#endregion
				#region Guardarla si mejora a las cercanas
					for(k = n - 1; k >= 0; k--)
						if ia_distancia_celdas(oa, ob, _cands[k][2], _cands[k][3]) < IA_PLANTILLA_SEPARACION{
							if _cands[k][0] <= v
								break
							array_delete(_cands, k, 1)
						}
					if k >= 0
						continue
					n = array_length(_cands)
					for(k = 0; k < n and _cands[k][0] <= v; k++){}
					array_insert(_cands, k, [v, p, oa, ob, _inv])
					if n >= IA_PLANTILLA_INTENTOS
						array_pop(_cands)
				#endregion
			}
		}
		return _cands
	}
}