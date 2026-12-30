function ia_evaluar_anclas(_anclas, _obra, _tiles_usados){
	with control{
		var _cands = array_create(0, [0, null_plantilla, 0, 0, 0, 0]), i = 0, j = 0, k = 0, c = array_create(0, 0), e = array_create(0, 0), p = null_plantilla, v = array_create(0, 0), oa = 0, ob = 0, _libres = 0, _mejor = array_create(0, 0), _min = 0, _lejos = 0
		var len = 0, len_2 = 0, len_3 = 0
		array_sort(_anclas, ia_comparar)
		len = array_length(_anclas)
		for(i = 0; i < len and array_length(_cands) < (is_undefined(_obra.tomas) ? IA_PLANTILLA_INTENTOS : IA_TOMA_SITIOS); i++){
			v = _anclas[i]
			for(k = array_length(_cands) - 1; k >= 0; k--)
				if ia_distancia_celdas(v[1], v[2], _cands[k][4], _cands[k][5]) < IA_PLANTILLA_SEPARACION
					break
			if k >= 0
				continue
			_min = infinity
			len_2 = array_length(_obra.plantillas)
			for(j = 0; j < len_2; j++){
				p = _obra.plantillas[j]
				e = p.piezas[0]
				if e[1] != v[3]
					continue
				oa = v[1] - e[2] - ((v[2] - e[3]) & e[3] & 1)
				ob = v[2] - e[3]
				for(k = array_length(p.reserva) - 1; k >= 0; k--){
					c = ia_plantilla_celda(p.reserva[k][1], p.reserva[k][2], oa, ob)
					if not ia_solido_libre(c[0], c[1], p.reserva[k][0], edificio_size[id_planta_de_enriquecimiento], _tiles_usados)
						break
				}
				if k >= 0
					continue
				#region Comprobar que caben todas las piezas
					for(k = array_length(p.piezas) - 1; k >= 0; k--){
						e = p.piezas[k]
						c = ia_plantilla_celda(e[2], e[3], oa, ob)
						if not ia_solido_libre(c[0], c[1], e[1], edificio_size[e[0]], _tiles_usados) or (ia_emite[e[0]] and ia_vecinos_receptores(get_size(c[0], c[1], e[1], edificio_size[e[0]]), k = p.desecho ? ia_edificio_sale[e[0]] : _obra.producto) < 0)
							break
					}
					if k >= 0
						continue
				#endregion
				_lejos = 0
				if array_length(p.salida) > 0{
					c = ia_plantilla_celda(p.salida[0], p.salida[1], oa, ob)
					if not ia_solido_libre(c[0], c[1], 0, 1, _tiles_usados) or ia_grid_real[# c[0], c[1]] >= _min or ia_contacto_ajeno(c[0], c[1], _obra.producto, _tiles_usados)
						continue
					_lejos = ia_grid_real[# c[0], c[1]]
				}
				#region Comprobar que quedan celdas para las cintas
					e = p.piezas[p.boca]
					c = ia_plantilla_celda(e[2], e[3], oa, ob)
					c = get_arround(c[0], c[1], e[1], edificio_size[e[0]])
					_libres = 0
					len_3 = array_length(c)
					for(k = 0; k < len_3; k += 2){
						if c[k] < 0 or c[k + 1] < 0 or c[k] >= xsize or c[k + 1] >= ysize
							continue
						if _tiles_usados[# c[k], c[k + 1]] = 1
							break
						_libres += (_tiles_usados[# c[k], c[k + 1]] = 0 and ia_bloqueo[# c[k], c[k + 1]] < IA_SUELO_AISLADO)
					}
					if k < array_length(c) or _libres < array_length(_obra.fuentes) + 2 * (_obra.producto >= 0) + 2 * (p.desecho >= 0)
						continue
				#endregion
				_min = _lejos
				_mejor = [v[0], p, oa, ob, v[1], v[2]]
				if _lejos = 0
					break
			}
			if not is_infinity(_min)
				array_push(_cands, _mejor)
		}
		return _cands
	}
}
