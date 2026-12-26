function ia_evaluar_anclas(_anclas, _obra, _tiles_usados){
	with control{
		var _cands = array_create(0, [0, null_plantilla, 0, 0, 0, 0]), i, j, k, c, e, p, v, oa, ob, _libres
		array_sort(_anclas, ia_comparar)
		var len_anclas = array_length(_anclas)
		for(i = 0; i < len_anclas and array_length(_cands) < IA_PLANTILLA_INTENTOS; i++){
			v = _anclas[i]
			for(k = array_length(_cands) - 1; k >= 0; k--)
				if ia_distancia_celdas(v[1], v[2], _cands[k][4], _cands[k][5]) < IA_PLANTILLA_SEPARACION
					break
			if k >= 0
				continue
			var len_plantillas = array_length(_obra.plantillas)
			for(j = 0; j < len_plantillas; j++){
				p = _obra.plantillas[j]
				e = p.piezas[0]
				if e[1] != v[3]
					continue
				oa = v[1] - e[2] - ((v[2] - e[3]) & e[3] & 1)
				ob = v[2] - e[3]
				#region Comprobar que caben todas las piezas
					for(k = array_length(p.piezas) - 1; k >= 0; k--){
						e = p.piezas[k]
						c = ia_plantilla_celda(e[2], e[3], oa, ob)
						if not ia_solido_libre(c[0], c[1], e[1], edificio_size[e[0]], _tiles_usados) or (ia_emite[e[0]] and ia_vecinos_receptores(get_size(c[0], c[1], e[1], edificio_size[e[0]]), _obra.producto) < 0)
							break
					}
					if k >= 0
						continue
				#endregion
				#region Comprobar que quedan celdas para las cintas
					e = p.piezas[p.boca]
					c = ia_plantilla_celda(e[2], e[3], oa, ob)
					c = get_arround(c[0], c[1], e[1], edificio_size[e[0]])
					_libres = 0
					var len_c = array_length(c)
					for(k = 0; k < len_c; k += 2){
						if c[k] < 0 or c[k + 1] < 0 or c[k] >= xsize or c[k + 1] >= ysize
							continue
						if _tiles_usados[# c[k], c[k + 1]] = 1
							break
						_libres += (_tiles_usados[# c[k], c[k + 1]] = 0 and ia_bloqueo[# c[k], c[k + 1]] < IA_SUELO_AISLADO)
					}
					if k < array_length(c) or _libres < array_length(_obra.fuentes) + 2 * (_obra.producto >= 0)
						continue
				#endregion
				array_push(_cands, [v[0], p, oa, ob, v[1], v[2]])
				break
			}
		}
		return _cands
	}
}
